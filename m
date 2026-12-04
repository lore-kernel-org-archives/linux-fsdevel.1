Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368732;
	b=TmPWK4kfKwNYZKTwGVn1/SVLuRkHup3GFoROptM+iHiOg4oRe4120WlznLPRXfXU/Gde
	 kTt7GDprZqHIrZgD93GfF3841kv6Hq65/EAmLusr3DLi2a6ewrjzzuI9BVfEpv6tSM8nG
	 hm7aaSPaa7/YWppMKjkuO4oPtbNamSp9ueHwDUS19Q3MdpFOOyJNYI6hCSsSRjZIIdBeR
	 AaSwBh1H6eJRtNchC3hqIQsR1Axgkj+2B1HRRg8WPTLdmlr62aYPHlRN+0makK1Pt6wlx
	 DAUXXZ3G0BvnaUehlKUlKWEIrV1EgPmZBsyMpxqQM6bPvuuHAKpFv25qSZA9QgQWiRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368732;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=NlWUvyNwnV2j1R/41WHrVXL3/hCvIMBjkTZHAS61/As=;
	b=KSTmD+AzXp/HNyvTel6Ed04L1vhC9JpnY0whXZ+fppPQI38BJMG1YYvWTnxUPMc9S2fH
	 +KiaiEoTunvpLAfZ5cpzY7j9/dAKcak8YSzb8sBjCG3jE/nfrqyxHHNUw50ZQc0AwfTVn
	 AacXjYFW0ID+K8QYjjqU2od1uxrwOXd1VDHW+b8XCNVmfceTjNMxAM4E9yXM2b7V77Nuf
	 7Uumo3yDpzXIb0QKwI0LppwD3rRKDjYPox6ix6jIdfXTLSKENojiTlor8NP4cwvtxffC5
	 EkgNHL6VStAICMj/WcBvnvbe5JHHcT4qre3K0Wf/1J+rzy9jevIthUeInJE2WUBs1EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B043B606A322;
	Fri,  4 Dec 2026 07:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B043B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jgjXR47BdzMlFJ;
	Fri, 04 Dec 2026 08:18:47 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: listout@listout.xyz
To: jack@suse.cz
Cc: amir73il@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+21acc08140e9f736ec77@syzkaller.appspotmail.com,
	Brahmajit Das <bdas@suse.de>
Subject: [PATCH] inotify: avoid transient zero mask when updating an existing watch
Date: Fri,  4 Dec 2026 12:48:39 +0530
Message-ID: <20261204071839.1136609-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6b123d7d.af49525d.22c80d.01e2.GAE@google.com>
References: <6b123d7d.af49525d.22c80d.01e2.GAE@google.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jgjXR47BdzMlFJ

From: Brahmajit Das <bdas@suse.de>

inotify_update_existing_watch() updates fsn_mark->mask under
fsn_mark->lock in two steps when replacing the mask:

	fsn_mark->mask = 0;
	fsn_mark->mask |= inotify_arg_to_mask(inode, arg);

send_to_group() reads mark->mask locklessly under fsnotify_mark_srcu,
so a concurrent event can see the intermediate zero mask. The event is
then dropped even if the watch reports it in both the old and new
state. KCSAN reports this as a data race.

Build the new mask and flags in local variables and publish each with a
single WRITE_ONCE(). Annotate the lockless read in send_to_group() with
READ_ONCE().

There is no reproducer. The change was build-tested with KCSAN enabled
but not runtime-tested.

This patch was developed with help from an AI coding assistant.

Reported-by: syzbot+21acc08140e9f736ec77@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=21acc08140e9f736ec77
Signed-off-by: Brahmajit Das <bdas@suse.de>
---
 fs/notify/fsnotify.c             |  2 +-
 fs/notify/inotify/inotify_user.c | 23 +++++++++++++++++------
 2 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/fs/notify/fsnotify.c b/fs/notify/fsnotify.c
index 8657bb94dfa8..449d8bca27ee 100644
--- a/fs/notify/fsnotify.c
+++ b/fs/notify/fsnotify.c
@@ -358,7 +358,7 @@ static int send_to_group(__u32 mask, const void *data, int data_type,
 	/* Are any of the group marks interested in this event? */
 	fsnotify_foreach_iter_mark_type(iter_info, mark, type) {
 		group = mark->group;
-		marks_mask |= mark->mask;
+		marks_mask |= READ_ONCE(mark->mask);
 		marks_ignore_mask |=
 			fsnotify_effective_ignore_mask(mark, is_dir, type);
 	}
diff --git a/fs/notify/inotify/inotify_user.c b/fs/notify/inotify/inotify_user.c
index 5f19c24ec187..aa0fde88013e 100644
--- a/fs/notify/inotify/inotify_user.c
+++ b/fs/notify/inotify/inotify_user.c
@@ -541,6 +541,8 @@ static int inotify_update_existing_watch(struct fsnotify_group *group,
 	struct inotify_inode_mark *i_mark;
 	int replace = !(arg & IN_MASK_ADD);
 	int create = (arg & IN_MASK_CREATE);
+	unsigned int flags;
+	__u32 mask;
 	int ret;
 
 	fsn_mark = fsnotify_find_inode_mark(inode, group);
@@ -554,12 +556,21 @@ static int inotify_update_existing_watch(struct fsnotify_group *group,
 	i_mark = container_of(fsn_mark, struct inotify_inode_mark, fsn_mark);
 
 	spin_lock(&fsn_mark->lock);
-	if (replace) {
-		fsn_mark->mask = 0;
-		fsn_mark->flags &= ~INOTIFY_MARK_FLAGS;
-	}
-	fsn_mark->mask |= inotify_arg_to_mask(inode, arg);
-	fsn_mark->flags |= inotify_arg_to_flags(arg);
+	/*
+	 * Event delivery reads the mark mask locklessly under SRCU, so build
+	 * the new values locally and publish each with a single store.
+	 * Otherwise a concurrent reader could see a transient zero mask and
+	 * drop an event the watch was meant to report in both its old and
+	 * new state.
+	 */
+	mask = replace ? 0 : fsn_mark->mask;
+	flags = fsn_mark->flags;
+	if (replace)
+		flags &= ~INOTIFY_MARK_FLAGS;
+	mask |= inotify_arg_to_mask(inode, arg);
+	flags |= inotify_arg_to_flags(arg);
+	WRITE_ONCE(fsn_mark->mask, mask);
+	WRITE_ONCE(fsn_mark->flags, flags);
 	spin_unlock(&fsn_mark->lock);
 
 	fsnotify_recalc_mask(fsn_mark->connector);
-- 
2.56.1

