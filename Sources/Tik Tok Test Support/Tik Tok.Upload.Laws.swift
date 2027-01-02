public import HTTP
public import HTTP_Router
import HTTP_Router_Interface
public import Tik_Tok

extension `Tik Tok`.Upload {
    public enum Laws {}
}

extension `Tik Tok`.Upload.Laws {
    public static func reads(_ call: TikTok.Upload.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: TikTok.Upload.router)
    }
}
