local ntf = require("ntf")
local describe, it, before_each, after_each = ntf.describe, ntf.it, ntf.before_each, ntf.after_each
local helper = require("curstr.test.helper")
local curstr = require("curstr")
local assert = helper.typed_assert(ntf.assert)

describe("url source", function()
  before_each(helper.before_each)
  after_each(helper.after_each)

  local execute = function()
    local opened = nil
    curstr.execute("url", {
      action_opts = {
        open = function(url)
          opened = url
        end,
      },
    })
    return opened
  end

  it("can open url", function()
    helper.set_lines([[see https://example.com/path?a=1&b=2#frag for details]])
    helper.search("example")

    assert.equal("https://example.com/path?a=1&b=2#frag", execute())
  end)

  it("removes trailing punctuation", function()
    helper.set_lines([[(see https://example.com/path).]])
    helper.search("example")

    assert.equal("https://example.com/path", execute())
  end)

  it("picks the url under the cursor", function()
    helper.set_lines([[http://first.example.com http://second.example.com]])
    helper.search("second")

    assert.equal("http://second.example.com", execute())
  end)

  it("does nothing if cursor is not on url", function()
    helper.set_lines([[text https://example.com]])

    assert.equal(nil, execute())
  end)
end)
