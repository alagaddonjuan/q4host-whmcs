<div class="card mb-4">
    <div class="card-header d-flex align-items-center justify-content-between">
        <h3 class="card-title mb-0">{lang key="announcementstitle"}</h3>
    </div>
    <div class="card-body p-4">

        <div class="announcements">
            {foreach $announcements as $announcement}
                <div class="announcement pb-4 mb-4 border-bottom">
                    <div class="d-flex flex-wrap align-items-center justify-content-between mb-2">
                        <span class="badge badge-light text-primary border px-3 py-2" style="font-size: 12px; border-radius: 6px;">
                            <i class="far fa-calendar-alt fa-fw mr-1"></i>
                            {$carbon->createFromTimestamp($announcement.timestamp)->format('jS F Y')}
                        </span>
                        {if $announcement.editLink}
                            <a href="{$announcement.editLink}" class="btn btn-outline-secondary btn-sm show-on-hover">
                                <i class="fas fa-pencil-alt fa-fw"></i>
                                {lang key='edit'}
                            </a>
                        {/if}
                    </div>

                    <h2 class="h4 mb-2" style="font-weight: 700;">
                        <a href="{routePath('announcement-view', $announcement.id, $announcement.urlfriendlytitle)}" style="color: var(--q4i-secondary);">
                            {$announcement.title}
                        </a>
                    </h2>

                    <article class="text-muted mb-3">
                        {if $announcement.text|strip_tags|strlen < 350}
                            {$announcement.text}
                        {else}
                            {$announcement.summary}
                        {/if}
                    </article>

                    <a href="{routePath('announcement-view', $announcement.id, $announcement.urlfriendlytitle)}" class="btn btn-primary btn-sm px-3">
                        {lang key="announcementscontinue"}
                        <i class="far fa-arrow-right ml-1"></i>
                    </a>
                </div>
            {foreachelse}
                {include file="$template/includes/alert.tpl" type="info" msg="{lang key='noannouncements'}" textcenter=true}
            {/foreach}
        </div>

    </div>
</div>

{if $prevpage || $nextpage}
    <nav aria-label="Announcements navigation">
        <ul class="pagination justify-content-center">
            {foreach $pagination as $item}
                <li class="page-item{if $item.disabled} disabled{/if}{if $item.active} active{/if}">
                    <a class="page-link" href="{$item.link}">{$item.text}</a>
                </li>
            {/foreach}
        </ul>
    </nav>
{/if}

{if $announcementsFbRecommend}
    <script>
        (function(d, s, id) {
            var js, fjs = d.getElementsByTagName(s)[0];
            if (d.getElementById(id)) {
                return;
            }
            js = d.createElement(s); js.id = id;
            js.src = "//connect.facebook.net/{lang key='locale'}/all.js#xfbml=1";
            fjs.parentNode.insertBefore(js, fjs);
        }(document, 'script', 'facebook-jssdk'));
    </script>
{/if}
