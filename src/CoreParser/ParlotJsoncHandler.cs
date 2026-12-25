#if USE_PARLOT
namespace Core;

using Global;

public class ParlotJsonHandler : IParseJson
{
    public ParlotJsonHandler()
    {
    }
    public object? ParseJson(string json)
    {
        return Core.ParlotJsoncParser.ParseJson(json);
    }
    public object?[] ParseJsonSequence(string jsonSequenceString)
    {
        return Core.ParlotJsoncParser.ParseJsonSequence(jsonSequenceString);
    }
}
#endif
