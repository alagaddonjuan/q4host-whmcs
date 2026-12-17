<div class="card mb-4">
    <div class="card-body p-4 p-md-5">
        <div class="d-flex flex-wrap align-items-center justify-content-between mb-3">
            <ul class="list-inline mb-0">
                <li class="list-inline-item text-muted pr-3">
                    <i class="far fa-calendar-alt fa-fw text-primary mr-1"></i>
                    {$carbon->createFromTimestamp($timestamp)->format('l, jS F, Y')}
                </li>
                <li class="list-inline-item text-muted">
                    <i class="far fa-clock fa-fw text-primary mr-1"></i>
                    {$carbon->createFromTimestamp($timestamp)->format('H:ia')}
                </li>
            </ul>
            {if $twittertweet}
                <div>
                    <a href="https://twitter.com/share" class="twitter-share-button" data-count="vertical" data-size="large" data-via="{$twitterusername}">
                        Tweet
                    </a>
                    <script src="https://platform.twitter.com/widgets.js"></script>
                </div>
            {/if}
        </div>

        <h1 class="h2 mb-4" style="color: var(--q4i-secondary); font-weight: 700;">
            {$title}
        </h1>

        <div class="py-3 border-top">
            {$text}
        </div>

        {if $facebookrecommend}
            <div id="fb-root"></div>
            <script>
                (function(d, s, id) {
                    var js, fjs = d.getElementsByTagName(s)[0];
                    if (d.getElementById(id)) {
                        return;
                    }
                    js = d.createElement(s);
                    js.id = id;
                    js.src = "//connect.facebook.net/en_US/all.js#xfbml=1";
                    fjs.parentNode.insertBefore(js, fjs);
                }(document, 'script', 'facebook-jssdk'));
            </script>
            <div class="fb-like mt-3" data-href="{fqdnRoutePath('announcement-view', $id, $urlfriendlytitle)}" data-send="true" data-width="450" data-show-faces="true" data-action="recommend">
            </div>
        {/if}
    </div>
</div>

{if $facebookcomments}
    <div class="card mb-4">
        <div class="card-body p-4">
            <div id="fb-root">
            </div>
            <script>
                (function(d, s, id) {
                    var js, fjs = d.getElementsByTagName(s)[0];
                    if (d.getElementById(id)) {
                        return;
                    }
                    js = d.createElement(s);
                    js.id = id;
                    js.src = "//connect.facebook.net/en_US/all.js#xfbml=1";
                    fjs.parentNode.insertBefore(js, fjs);
                }(document, 'script', 'facebook-jssdk'));
            </script>
            <fb:comments href="{fqdnRoutePath('announcement-view', $id, $urlfriendlytitle)}" num_posts="5" width="100%"></fb:comments>
        </div>
    </div>
{/if}

<div class="d-flex justify-content-between align-items-center">
    <a href="{routePath('announcement-index')}" class="btn btn-outline-primary px-4">
        <i class="fas fa-arrow-left mr-1"></i>
        {lang key='clientareabacklink'}
    </a>

    {if $editLink}
        <a href="{$editLink}" class="btn btn-outline-secondary px-4">
            <i class="fas fa-pencil-alt fa-fw mr-1"></i>
            {lang key='edit'}
        </a>
    {/if}
</div>
