Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763755;
	b=d+zNYma82joxFjwWgzaNhHtyfzFE3C1Y8tFCjpCrPhGz2oaUzxjzCgcknKJvj+kHp90r
	 SY9+B2VrduNVIMiQt3X2BYPLN3YDLAiZYNZ80ZEMHGY4Byyz4iFvS+3PqNeMxbIPTeMNp
	 2+HBrqZkUYsyZSeGVhbyWuiotu+YkmjimaY+cujs8P5we27Ll3c+LYePaFcD3Zd0kxsLq
	 3jVkew+lLjXr5HM7jfymuLgJ9EjF+uT4hNLU5qTLT+kfEfKEyhOhthBSMyTeLHHFsRIse
	 whhH5mGhiwc806PL3akNAGPVi0FThR4iZpL1o0JU3e75+omY8xtmioOYopYfs7A8g9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=gbAWVg3OXENTdiMcG/KIROHDo3kAO03Y3lcTNOiXQzQ=;
	b=ePwN9C6ufrsugXmuvLP4dKcs7edHbIBwssMwBrkLdt81lroe1ZQj2Pu6lSemdq/5UVfd
	 nKYa7RPkUqAyHNm8wcirkfOpOkVGjS9zvSeujjT4YbAzj4Bije7eQA/QjVlAaKd63dMid
	 +UOZDcDKlhd4wNF4zAMsrm92grnMpDvZnF1ngrhErb424gzwyqSCMn0jlFuUCehIzFBB3
	 t7s4VwsPVDpx62KNz+oxyFfUjs8xy1m8QkG3fxcZNfMD674d6815TQBCh2B/2ieCupVZl
	 SUADj8eTXfqQhHcJNoL49whueBWYx+CE5wY7ZG03vxWFL4Tt4gV9KAS03bV69rjL/XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IfoPi0WW;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F50606A32D
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 21:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F50606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IfoPi0WW
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so30318137.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 13:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796763754; x=1797368554; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gbAWVg3OXENTdiMcG/KIROHDo3kAO03Y3lcTNOiXQzQ=;
        b=IfoPi0WWGGzwajtpgNsjVX92PV9xqD7J3UuRRaeot+UiaNXOrm7owgSzJpEe5Ml/LM
         9PX4X24cks4UC5SM4TJ752EAM8CKk0IEuW9Nm9nynDm/icFkgqYAiLXWD681y1oxiKNa
         shRq0p5TLzWiwj4hpjqLyCwxmqp39IKvWegQQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763754; x=1797368554;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gbAWVg3OXENTdiMcG/KIROHDo3kAO03Y3lcTNOiXQzQ=;
        b=s//8ybaDlG1nIDOx2ouUM8kvDw+yAgWipE2x9748VWgRwGh6Oq/z1LhAGoNmL8cpvN
         lTZCSNbFDS/fbSzhHHrF9oUQwNM+zXtE1ZUHRCngronvxzRMtdiYEzc8vCSDIJYDkiY0
         Kot3rYUivdxpUa7Vb57iy98jJ23/fdq4irJtzsn9veDVHZykhy/Nj61nVBONuemQn864
         i5fHVqgO7qxXBtMLUZ6YyzKmatS2ulFpn46wbHLb2KOQmJUBD0fY6tXcD8UxDUTwvaiE
         pnueZ0nW2gk+JD3hZWZRIk/Tta9AOJeuH9po7W+X2g3TWzuLRqYYMO0bku5rAyHHc0uZ
         sYHw==
X-Forwarded-Encrypted: i=1; AL+hErGc9/8296EvhGGT8pdDwMGm5MFrjOnRTLxqLHSmLkDJV3HZ/PJ69j1QLeC1SDoH6tIRgVETWdsul3xQrtfp@vger.kernel.org
X-Gm-Message-State: AB4q+uHq0FinQLg57+vkGXUqfZ88BKLHZK78gSyphMf8KbYeGnizkwA8
	md/T5Of2eYSC+MT1JlCENJFxfVkKYmAzxEM7+6dF8kTOJX8aIdzmNArp+VImV0HChsA=
X-Gm-Gg: AZFdTZd2yFZtY/9q9Q5Av6gn6ZScsZVhg5X1kfKclR96Z/1A9Iz6GjAQKs0s7kZCoW+
	IPvKJGUXuGiRwg2vPfJlqRVjEa9ZhWBY5S14ZsUlp/c1O+BD4nlfR3mJUvcEv1QDF5QPKF7yupa
	FobREWdBBK3U2kaNneO/gG6hFFE6G2THsHQ4aAHCj0Uuurgdr68u723Kl07ilsyt3KWXUi8fu+R
	/gRM6kzNzP4IOAPD+12s4186xiSu1CYSjCbJ1DdXuqudij8ZLZ21KgXxHdcGJdsDKkBb67ipwpN
	dG5rsqjRa2Ect+3VT9btaImhtLkq7QC+f2JQWHQzfMDt2RYOVPZ4+klg+bN5P54oPl2YbWnAB55
	KeDBdbZkzHfNRiodZgu3+0YIJ4qKWCjVl0XFWCCSqgUZscuLywh17emLjvz8rsW94J7uWItLRR4
	EGIws/GmkDOgDTq6PWBoRPvW5lX4vnzVfjZVaV20K2iplyyF94tNmC/2EWt61jN4GUS8PkxmiC6
	UMK9LRaJhEE3pqcH0e4YNoaVdYJtPHSuJTdNaIUrAanuM9L6drax9PRbGCGEFQlQV1zp8RS0MRV
	0fFTodgHBIdIKqlkfhf8yAF4LZuBISxp+0rXbZFxA7as5V32NWrr0U1S5kXV7dL/avjrK1vAQEO
	CVZbgG0MoWgbe6xSDmGalurJzpcmo17qG5SltYmoxNTHtjMmS9LUvrgRa1t00ZC3dYZ7yfmF0Ww
	mVsN0n/tlQDOtR1/JVjmE+xSLEUqpn5Zk9NH40BQgJmDw5jnFi+B4E44z6HGlGDDG3KRTVnnsz8
	U1IwWn4cSsIelP8k0o=
X-Received: by 2002:a05:6102:5106:b0:7d0:3ed0:c61d with SMTP id ada2fe7eead31-7db48adecd4mr368108137.2.1796763754019;
        Tue, 08 Dec 2026 13:02:34 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db481730a1sm259512137.2.2026.12.08.13.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:02:33 -0800 (PST)
Date: Tue, 08 Dec 2026 16:02:31 -0500
Message-ID: <16413db87c8b5e5a8b0f8e1002bb34c4287b7646.1796763728.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2] proc: consoles: Stop repeating the last console when the
 list changes between reads
To: pmladek@suse.com,
    john.ogness@linutronix.de
Cc: rostedt@goodmis.org,
    senozhatsky@chromium.org,
    printk@lists.linux.dev,
    leitao@debian.org,
    andriy.shevchenko@intel.com,
    gregkh@linuxfoundation.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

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
right behind it. So if each console gets a new, higher list_id when it
is registered or moved from the head to behind it, the consoles behind
the head are always in decreasing list_id order. A reader then only has
to remember the list_id below which consoles are still to be shown, and
which console it showed as the head.

Consoles registered while a reader is partway through the list are
completely ignored. Once it has reached the end, further reads return
nothing until it reads from the start again.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
v2: Don't use show() only (Andy)

 fs/proc/consoles.c      | 58 +++++++++++++++++++++++++++++++++++------
 include/linux/console.h |  2 ++
 kernel/printk/printk.c  | 11 ++++++++
 3 files changed, 63 insertions(+), 8 deletions(-)

diff --git a/fs/proc/consoles.c b/fs/proc/consoles.c
index b7cab1ad990d..278edbd900bb 100644
--- a/fs/proc/consoles.c
+++ b/fs/proc/consoles.c
@@ -68,11 +68,36 @@ static int show_console_dev(struct seq_file *m, void *v)
 	return 0;
 }
 
+/*
+ * Consoles behind the head are in decreasing list_id order, so those below
+ * @bound are the ones still to be shown. Another console can take the
+ * head's place between reads, hence @head_id (0 means none yet).
+ */
+struct consoles_iter {
+	u64 bound;
+	u64 head_id;
+};
+
+static struct console *c_pending(struct consoles_iter *iter,
+				 struct console *con)
+{
+	hlist_for_each_entry_from(con, node)
+		if (con->list_id < iter->bound)
+			return con;
+
+	return NULL;
+}
+
+static struct console *c_after(struct console *con)
+{
+	return hlist_entry_safe(con->node.next, struct console, node);
+}
+
 static void *c_start(struct seq_file *m, loff_t *pos)
 	__acquires(&console_mutex)
 {
-	struct console *con;
-	loff_t off = 0;
+	struct consoles_iter *iter = m->private;
+	struct console *head;
 
 	/*
 	 * Hold the console_list_lock to guarantee safe traversal of the
@@ -80,19 +105,35 @@ static void *c_start(struct seq_file *m, loff_t *pos)
 	 * place to store the SRCU cookie.
 	 */
 	console_list_lock();
-	for_each_console(con)
-		if (off++ == *pos)
-			break;
 
-	return con;
+	if (!*pos) {
+		iter->bound = U64_MAX;
+		iter->head_id = 0;
+	}
+
+	head = hlist_entry_safe(console_list.first, struct console, node);
+	if (!head)
+		return NULL;
+
+	if (head->list_id != iter->head_id && head->list_id < iter->bound)
+		return head;
+
+	return c_pending(iter, c_after(head));
 }
 
 static void *c_next(struct seq_file *m, void *v, loff_t *pos)
 {
+	struct consoles_iter *iter = m->private;
 	struct console *con = v;
+	struct console *next;
 
 	++*pos;
-	return hlist_entry_safe(con->node.next, struct console, node);
+	if (&con->node == console_list.first)
+		iter->head_id = con->list_id;
+
+	next = c_pending(iter, c_after(con));
+	iter->bound = next ? next->list_id + 1 : 0;
+	return next;
 }
 
 static void c_stop(struct seq_file *m, void *v)
@@ -110,7 +151,8 @@ static const struct seq_operations consoles_op = {
 
 static int __init proc_consoles_init(void)
 {
-	proc_create_seq("consoles", 0, NULL, &consoles_op);
+	proc_create_seq_private("consoles", 0, NULL, &consoles_op,
+				sizeof(struct consoles_iter), NULL);
 	return 0;
 }
 fs_initcall(proc_consoles_init);
diff --git a/include/linux/console.h b/include/linux/console.h
index df23148987ee..b02f4d2422d2 100644
--- a/include/linux/console.h
+++ b/include/linux/console.h
@@ -325,6 +325,7 @@ struct nbcon_write_context {
  * @dropped:		Number of unreported dropped ringbuffer records
  * @data:		Driver private data
  * @node:		hlist node for the console list
+ * @list_id:		Orders the consoles behind the head of the console list
  *
  * @nbcon_state:	State for nbcon consoles
  * @nbcon_seq:		Sequence number of the next record for nbcon to print
@@ -353,6 +354,7 @@ struct console {
 	unsigned long		dropped;
 	void			*data;
 	struct hlist_node	node;
+	u64			list_id;
 
 	/* nbcon console specific members */
 
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 5dbcf8a9909b..2d5a6c8b14b4 100644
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
@@ -4041,6 +4043,12 @@ static u64 get_init_console_seq(struct console *newcon, bool bootcon_registered)
 #define console_first()				\
 	hlist_entry(console_list.first, struct console, node)
 
+static void console_new_list_id(struct console *con)
+{
+	lockdep_assert_console_list_lock_held();
+	con->list_id = ++console_list_id;
+}
+
 static int unregister_console_locked(struct console *console);
 
 /*
@@ -4185,6 +4193,7 @@ void register_console(struct console *newcon)
 	 * Put this console in the list - keep the
 	 * preferred driver at the head of the list.
 	 */
+	console_new_list_id(newcon);
 	if (hlist_empty(&console_list)) {
 		/* Ensure CON_CONSDEV is always set for the head. */
 		newcon->flags |= CON_CONSDEV;
@@ -4193,6 +4202,7 @@ void register_console(struct console *newcon)
 	} else if (newcon->flags & CON_CONSDEV) {
 		/* Only the new head can have CON_CONSDEV set. */
 		console_srcu_write_flags(console_first(), console_first()->flags & ~CON_CONSDEV);
+		console_new_list_id(console_first());
 		hlist_add_head_rcu(&newcon->node, &console_list);
 
 	} else {
@@ -4399,6 +4409,7 @@ void console_force_preferred_locked(struct console *con)
 
 	/* Only the new head can have CON_CONSDEV set. */
 	console_srcu_write_flags(cur_pref_con, cur_pref_con->flags & ~CON_CONSDEV);
+	console_new_list_id(cur_pref_con);
 	hlist_add_head_rcu(&con->node, &console_list);
 }
 EXPORT_SYMBOL(console_force_preferred_locked);

base-commit: 855c33cbf9070ef363e8a9769167e332d41c84f5
-- 
2.56.1

