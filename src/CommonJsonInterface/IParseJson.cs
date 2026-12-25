namespace Global;

public interface IParseJson {
    public object? ParseJson(string jsonString);
    public object?[] ParseJsonSequence(string jsonSequenceString);
}
