Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798072;
	b=pfAm0405bXKllLz+oIY8zbO/YODr7SDicQdKAWsJ3zW6BeN9NTEIfxtwW+SeJ6NBQu9p
	 Y2daWqDeVDsVBkAe1wqMui0GVZkN127BVzH21U+Y9dvXu5LQiL8Uy2LNlxfQLAUackr4F
	 KQfAttVOHs0/SGV5uGKoULJ3fq7kdB086aTh0yf/ErYSR9vBB2NASLsU7lCcfsbMOxyR7
	 YJDTFlH3TWEQJXONbBjRCG+Yvm0FjylRwr13wxksf/2XGm5xm6D4rPtApeQlIiO8EVyct
	 wTvog4xuYzdAg2MJ1M1raMAGOhV4s6X/Mb1CmYMwW+WfiIZaehMV6razZ3z6Vq/RonA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=YNAbfPyJVPqYBz1h/39ZSqnG7XS7qqEoJdSyfIGJGrc=;
	b=TYdPIHRUxoWfrD/M8LkqjoUXwD7yPj4SoFsJ+U2Q4Q1B5JAD7c1aHiliwZmis6Pg8hHB
	 Rdx3oMUcGXyzCOsYQLiaYR7h52qRIxFT3EZTYovpXOJuCyFgaW/8tmkxp2bfOT8z9HFlI
	 5YxV0c1nCS6CZP6x5feeVSM9wnQzz62cVg50LsFHOd0vZgZ6Rw6X+VzqhJk+IMVn92Man
	 VZTN1XHhZg4oqqufqVIZ1Q3+BKpcPYiL9FmQMdSKRV1QVKGgpzftgUf7CahwAwse7Gp3+
	 K4jvvdWwYaM1bt5TRZAgurtzuReis1nCCfxO34FIlpc4OCZJ58gGNVPwz8zBegSeYhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sF3IPvHI;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40F7606A32F
	for <linux-fsdevel@vger.kernel.org>; Sun, 20 Dec 2026 20:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C40F7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sF3IPvHI
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so20580335e9.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 20 Dec 2026 12:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797798070; x=1798402870; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YNAbfPyJVPqYBz1h/39ZSqnG7XS7qqEoJdSyfIGJGrc=;
        b=sF3IPvHIyA+uHzTsiiZc0dvYvZ7fmR954eMIhzodIoiNFvjDwzbM0YXuESvbPnHlUc
         kuhQuxdC0Na7x5SfZS1XoPlFE/VAc2XE7Q+x3WmbeO63uBybW2cnn7qV5EThte9rnY49
         CXi63a0MNFHRy8yGJptKknWuHdGjp7yA2Z5eI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797798070; x=1798402870;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YNAbfPyJVPqYBz1h/39ZSqnG7XS7qqEoJdSyfIGJGrc=;
        b=yEw8c3eETjvizskwCPvhv5Eebds+NFZZ6kBfQObtiPM5ZtUTSduKkV267TAa8XKYMY
         K+Pm6pimvxgIm2ahNw+zHY0yBIgw28STUU3zFdLlqBMb+jhyASYw8IiIgvJAT+bPew9C
         szmqVnDk+NePea8r6DyG3MH43q452dHEr8j1VOPu++2LlzG2qj4+k63gNit2tDT3CFSX
         kvsYdFvXXILyphp4ZxJO/zsTXjUaLzekPLjwYsq6RHYGIn9OZpwH44Cv7ipH8O9UNl/P
         JUX+jVdhP7Hb1vWuUuJ9idE4hZXPvsG5oKquIvg/mUrzDwRkzVLM++ryvkPeZtiDy1rB
         CK7Q==
X-Forwarded-Encrypted: i=1; AL+hErHrPyqx3bwsiYfMolb9FhQEACnsGegQqjwkZoUj42AkRSPbN5GVRCVPRoB5rX9LROpkKqRmLzVjZw1NB0tW@vger.kernel.org
X-Gm-Message-State: AB4q+uEKy+xLZdcN1TXAj2XdTdoG5bDG3M0SfynTShqVizyJ7GBKrem8
	ISuc+8iTVQiAZBytlBbWRh9feA2rmDC9DiE3ejPcpWL5DUOk2suG004j9t/1vnJPwkw=
X-Gm-Gg: AZFdTZeCqc4enTHW7ccg1DIHamK56HGcFVumKgx79ENEmrYmZLQT+M7bEZ4osw1Gz4x
	wajRVj76ZoJd6VfdKN/Wh29n+cJrcg1Oku9gyz58LaVsgeJ+U6ui7t+mJAJetBOwetekGozNr7U
	vLUNRA1ZFUKPNNd+recN6mVOnt5mbilw9wf2kHslByJd4YKSniDIb10C7bkLe0no4MWnEgsJoB/
	J3tofrRNdNh4HN1SNbTOZ9lhblu0acymONKP9JVB7qF5xy71doY+XP9LntSCfbGK7HNAAvnBJ4C
	/xMpKI2BEeIixk0amYqipHxWIAY52lqanz40nRT1yeifmlmu5EIYGtA4VuVv22fOpnTQelnBDUU
	HjNf78nGlpS/OfGfFurwzjPkkr/qIu9CPARlJqgAGAk9C0ebE7TyAiZNF4qCuSZR1lA7eFrkXzC
	qIsIkpWguWABHbk5FZtIvLewCQ6iKyKMlov/R/SKIi8X2QxZG6jJj3UNJJJtL8+44vQYzzVUAls
	Wgo9RykG/rfups5OBvjezvffWiu0lKiL8WcXVJlLYXpSeeLEs1o/Wj93+zD0dlTjnXRe9ywKM73
	caQOhOnw8OUHpJbJm8dVlOvsH/vPypwxqGMBpZKhc7ZT2I7+lSFLK+8T8OLBBGGnXOojqg34nYU
	BYRSvEhWcvkumQXHRjhqoSXeurGJRdU/DlTRhkG4zA+gFqJNRWx5Mg/odja+dYN9ZU5Gl6vKBQR
	BVhIlno+7+GoK5kq3UqH3eL+auhyST+pXYqFb+poJtaYIMACI+4WY9qbWXxNfNxjA9FcSJE2Cwk
	OKDmvfVxwDcl/NMCKIPmKMfBTs76j/EzzOGMczLsOTDlXXMBnPVlW12YBFeLKef
X-Received: by 2002:a05:600c:348e:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdb7835866mr50071415e9.26.1797798069725;
        Sun, 20 Dec 2026 12:21:09 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm150590595e9.15.2026.12.20.12.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 12:21:07 -0800 (PST)
Date: Sun, 20 Dec 2026 12:21:05 -0800
From: Chris Down <chris@chrisdown.name>
To: pmladek@suse.com, john.ogness@linutronix.de
Cc: rostedt@goodmis.org, senozhatsky@chromium.org, printk@lists.linux.dev,
	leitao@debian.org, andriy.shevchenko@intel.com,
	gregkh@linuxfoundation.org, linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org
Subject: [PATCH v3] proc: consoles: Stop repeating the last console when the
 list changes between reads
Message-ID: <d4e2883c66228a2b4e0320d4b9c82501a4b730af.1797798034.git.chris@chrisdown.name>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Since commit 0d97bae9abbe ("netconsole: register one console per
target") in net-next, a console is registered or unregistered every time
a netconsole target is enabled or disabled through configfs. But this
can cause inconsistent behaviour like this;

    ttyS0                -W- (EC N  a)    4:64
    netcons_1churn10     -W- (E  N   )
    netcons_base0        -W- (E  N   )
    netcons_base0        -W- (E  N   )

The reason is that when a read() needs more of the list, seq_read_iter()
calls c_start() with the number of consoles it has shown so far.
c_start() then counts that many entries from the head of console_list to
find the next one. However, this only finds the right console if the
list hasn't changed.

In mainline with one netconsole target enabled this doesn't actually
even really need a race:

    # cd /sys/kernel/config/netconsole
    # { cat; echo 1 > t1/enabled; cat; } < /proc/consoles
    ttyS0                -W- (EC N  a)    4:64
    netcon0              -W- (E  N   )
    netcon0              -W- (E  N   )

So instead, let's find the place again by a key rather than by counting.

register_console() puts a new console either at the head of the list or
right behind it. So let's give each console a new, higher list_id the
first time it goes behind the head, and have a reader show the head and
then the rest from the highest list_id down. A reader then only has to
remember the list_id below which consoles are still to be shown, and
which console it showed as the head.

Consoles registered while a reader is partway through the list are
completely ignored. Once it has reached the end, further reads return
nothing until it reads from the start again.

Fixes: 23308ba54dcd ("console: add /proc/consoles")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
v3:

- Keep a console's list_id when it is moved behind the head again, as a
  reader which hadn't shown it yet would skip it (Sashiko)
- Show the consoles by list_id instead of in list order, since the two
  can now differ

v2: Don't use show() only (Andy)

v2 at https://lore.kernel.org/r/16413db87c8b5e5a8b0f8e1002bb34c4287b7646.1796763728.git.chris@chrisdown.name

 fs/proc/consoles.c      | 70 ++++++++++++++++++++++++++++++++++++-----
 include/linux/console.h |  3 ++
 kernel/printk/printk.c  | 13 ++++++++
 3 files changed, 78 insertions(+), 8 deletions(-)

diff --git a/fs/proc/consoles.c b/fs/proc/consoles.c
index b7cab1ad990d..ca36b1372020 100644
--- a/fs/proc/consoles.c
+++ b/fs/proc/consoles.c
@@ -68,11 +68,46 @@ static int show_console_dev(struct seq_file *m, void *v)
 	return 0;
 }
 
+/*
+ * The console shown as the head may be behind another head by now, hence
+ * @head_id. @in_order only holds until the lock is dropped.
+ */
+struct consoles_iter {
+	u64 bound;
+	u64 head_id;
+	bool in_order;
+};
+
+static bool c_pending(const struct consoles_iter *iter,
+		      const struct console *con)
+{
+	return con->list_id && con->list_id != iter->head_id &&
+	       con->list_id < iter->bound;
+}
+
+static struct console *c_find(struct consoles_iter *iter)
+{
+	struct console *con, *next = NULL;
+	u64 last = U64_MAX;
+
+	iter->in_order = true;
+	for_each_console(con) {
+		if (!c_pending(iter, con))
+			continue;
+		if (con->list_id > last)
+			iter->in_order = false;
+		last = con->list_id;
+		if (!next || con->list_id > next->list_id)
+			next = con;
+	}
+
+	return next;
+}
+
 static void *c_start(struct seq_file *m, loff_t *pos)
 	__acquires(&console_mutex)
 {
-	struct console *con;
-	loff_t off = 0;
+	struct consoles_iter *iter = m->private;
 
 	/*
 	 * Hold the console_list_lock to guarantee safe traversal of the
@@ -80,19 +115,37 @@ static void *c_start(struct seq_file *m, loff_t *pos)
 	 * place to store the SRCU cookie.
 	 */
 	console_list_lock();
-	for_each_console(con)
-		if (off++ == *pos)
-			break;
 
-	return con;
+	if (*pos)
+		return c_find(iter);
+
+	iter->bound = U64_MAX;
+	iter->head_id = 0;
+	return hlist_entry_safe(console_list.first, struct console, node);
 }
 
 static void *c_next(struct seq_file *m, void *v, loff_t *pos)
 {
+	struct consoles_iter *iter = m->private;
 	struct console *con = v;
+	struct console *next = con;
+
+	if (*pos)
+		iter->bound = con->list_id;
+	else
+		iter->head_id = con->list_id;
+
+	if (*pos && iter->in_order) {
+		hlist_for_each_entry_continue(next, node)
+			if (c_pending(iter, next))
+				break;
+	} else {
+		next = c_find(iter);
+	}
 
 	++*pos;
-	return hlist_entry_safe(con->node.next, struct console, node);
+	iter->bound = next ? next->list_id + 1 : 0;
+	return next;
 }
 
 static void c_stop(struct seq_file *m, void *v)
@@ -110,7 +163,8 @@ static const struct seq_operations consoles_op = {
 
 static int __init proc_consoles_init(void)
 {
-	proc_create_seq("consoles", 0, NULL, &consoles_op);
+	proc_create_seq_private("consoles", 0, NULL, &consoles_op,
+				sizeof(struct consoles_iter), NULL);
 	return 0;
 }
 fs_initcall(proc_consoles_init);
diff --git a/include/linux/console.h b/include/linux/console.h
index df23148987ee..3829c4a4ef60 100644
--- a/include/linux/console.h
+++ b/include/linux/console.h
@@ -325,6 +325,8 @@ struct nbcon_write_context {
  * @dropped:		Number of unreported dropped ringbuffer records
  * @data:		Driver private data
  * @node:		hlist node for the console list
+ * @list_id:		Set when the console first goes behind the head of the
+ *			console list, and 0 until then
  *
  * @nbcon_state:	State for nbcon consoles
  * @nbcon_seq:		Sequence number of the next record for nbcon to print
@@ -353,6 +355,7 @@ struct console {
 	unsigned long		dropped;
 	void			*data;
 	struct hlist_node	node;
+	u64			list_id;
 
 	/* nbcon console specific members */
 
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 5dbcf8a9909b..892db158f6e0 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -98,6 +98,8 @@ HLIST_HEAD(console_list);
 EXPORT_SYMBOL_GPL(console_list);
 DEFINE_STATIC_SRCU(console_srcu);
 
+static u64 console_list_id;
+
 /*
  * System may need to suppress printk message under certain
  * circumstances, like after kernel panic happens.
@@ -4041,6 +4043,13 @@ static u64 get_init_console_seq(struct console *newcon, bool bootcon_registered)
 #define console_first()				\
 	hlist_entry(console_list.first, struct console, node)
 
+static void console_set_list_id(struct console *con)
+{
+	lockdep_assert_console_list_lock_held();
+	if (!con->list_id)
+		con->list_id = ++console_list_id;
+}
+
 static int unregister_console_locked(struct console *console);
 
 /*
@@ -4185,6 +4194,7 @@ void register_console(struct console *newcon)
 	 * Put this console in the list - keep the
 	 * preferred driver at the head of the list.
 	 */
+	newcon->list_id = 0;
 	if (hlist_empty(&console_list)) {
 		/* Ensure CON_CONSDEV is always set for the head. */
 		newcon->flags |= CON_CONSDEV;
@@ -4193,9 +4203,11 @@ void register_console(struct console *newcon)
 	} else if (newcon->flags & CON_CONSDEV) {
 		/* Only the new head can have CON_CONSDEV set. */
 		console_srcu_write_flags(console_first(), console_first()->flags & ~CON_CONSDEV);
+		console_set_list_id(console_first());
 		hlist_add_head_rcu(&newcon->node, &console_list);
 
 	} else {
+		console_set_list_id(newcon);
 		hlist_add_behind_rcu(&newcon->node, console_list.first);
 	}
 
@@ -4399,6 +4411,7 @@ void console_force_preferred_locked(struct console *con)
 
 	/* Only the new head can have CON_CONSDEV set. */
 	console_srcu_write_flags(cur_pref_con, cur_pref_con->flags & ~CON_CONSDEV);
+	console_set_list_id(cur_pref_con);
 	hlist_add_head_rcu(&con->node, &console_list);
 }
 EXPORT_SYMBOL(console_force_preferred_locked);

base-commit: 855c33cbf9070ef363e8a9769167e332d41c84f5
-- 
2.56.1

