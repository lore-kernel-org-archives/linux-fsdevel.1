Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708118;
	b=ItfH7dJORqzWBni8p2dZZX8btbmNXoCg2XkNEW52Txwh5yRA+od0NSiX2XRdLWs4VyYs
	 e8XiP71jJHcA4wCpWlkTUa2G8+87CISaqEd1j3GshcgKiQ2cQAtPuGt1JcNP74NlMp5dN
	 /1qXUiJgRzoUGlWQE0HdJDqc1NnmK1fUddwFFE016P4FrhqmlbibqzB5j3l6dzuYjh4o0
	 QSL1U4UcSc9L9RXOkA4mYZo6RtAMEdeLRjQTanhFtVrkU/DrtVVWSzzmDrqWh6qNZt9kX
	 4DsOPamUpgnXsW+WxlXSY78k7d3dDZGPb5HH5v0aUIR1U6/2HGm5ijARYe7WeOcFBbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=65JrBNODLC8FD6tXqI/pmp17SJm43W0bcwYTAfekQGs=;
	b=TSzlIoziBr8nzcsprGScPekBcPYbzImwag+jOlNhJhUZ6djwjrRxn4dJjkD8Z0vLsSo0
	 KtbLOjfr6z9aSwBWy421Ywj8XP3ZGYSzOlp29WBOSFZ9IeE7N0SxdhQ7ruxS1018qh83f
	 y2pBFjDiatD3DqZWsyZhRaguZSRWiVZZUIx6E4H5m47xIFMrCb/64xLBLbdhP9QKZ0ZzC
	 zEyJN/6HVV1gz09KeY8KJSvJUZ8K1AxoalXmFwDz8LDM0xEkCL1A59tUIVt1jmiCoUn4c
	 v8tIlKdZOY5TbirACvFmhZf8PhgAQuH63soL12nMO0bvzgD/bqWDPk7ZS801ig7G95Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AHVeh3h3;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA01606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 05:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AHVeh3h3
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso33305107b3.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 21:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796708117; x=1797312917; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=65JrBNODLC8FD6tXqI/pmp17SJm43W0bcwYTAfekQGs=;
        b=AHVeh3h3Tkv4DtSMdXjPasqN/DQiPty75bk4S1OSX1ekqZCu9QmQggtK/tpiEiAiTZ
         8skuhKkYFwxFRLukVGgD5F8dlzTC3sdUYByfTIvRWwBUK2oU9oR1g3zgkeldiPap52XG
         QjqIHeaIfmbTMAlUH85YyWdM/AaoP+v+EVsOw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708117; x=1797312917;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=65JrBNODLC8FD6tXqI/pmp17SJm43W0bcwYTAfekQGs=;
        b=EE+ljU/t5voai8K2/2+6mADUzOnD/9tCx+qMpheROLS1Sf/gNVrds+SWxBw71n/7iU
         0z0Cf/R932pyj7CTDjGqAa4whQdpLTmnFZjhbuA7KfIw8ku3YMxrEnLEImX3/cZGBHJO
         +2MU5lYzet9pBDW1kmnwFFb4UMTomi+1z7XvAyfUuE7PfKwEEdayDctNX13faZGJXZZQ
         BQhkhYJWytf+AfkqEAmw5BaJ5H3hv+DtIwuU+Vl5KxaeDzWcKTfbPzFc0teaFPX33M9A
         qwlD/AfDs9wMfnFeq9uVX5tpjZFmrxmavyccWG7XgU8/gKGyXkPW+ihCUSjuqUAI/YEp
         1qxg==
X-Forwarded-Encrypted: i=1; AL+hErHltf5GuCQ2eKn98kDBKGCwwmeaogNdOr4LQ8ZoUevUvHo7pzDEN0HO1m/sXLvHGyL14ldkpi95vLoPT/4o@vger.kernel.org
X-Gm-Message-State: AB4q+uGzAfbsktDNQmJojJrhGvQDE0wIuslmgw7xIoJlsBJ4B8vx0M6l
	oQYp96CdSTiRT1It6jLDQMoud/8sh8OFrp5cBcE42EZjbG/H7xbUYGBSr3JG1aIKoD0=
X-Gm-Gg: AZFdTZeEBeqZHDdZDJGvAZ0am7iDIediklxSn6s+RGM0/eJIZAWdqZGiJEHlhssZL9o
	EBsZmigDzQBzQ+1cU6Z4ALDy4ojh4a0ZAw1rNrpSx6eQHJt2hERdBnC0poTW5PlXUiyLwMNxdte
	haJZ4+qQgpDwTRj/L/gLs3YtuC4USpMYlzhREGv/iPzD7U/4xJ/Zwxot93r6bQ3uTFORKqQtxKX
	QEp1vEUmuMSl6muPIM4sZJWPTieeLOiTgEQji148pPAXblFlCoCgh3YL59TNRXxolZPGPPcBY6J
	58ITKMyx26nMEHTGnSBA2SBnbp4LV+lkwZnlHQjXIEG1zlTpT+DCvcYwI7cNKW+f/ngKzlX+h0K
	KodigFK83F8QNBjHcrrKQWF94KVwKN4FhmcMcaKVgN7mraQHDReiVTLDxofMVVCWGeJVjVolkxa
	U1SIQzunOv+zl7lQvdSOyvvRG6TU+AHOZEihaVt3RjjGJRKTv5Bc+77LaH94tFgwTlHm3ITjyty
	gWw1wcCeAwItVlj6h5YBJ/2vKs7VvjG+Ee2I+6CTz+Bs2QMQwoJwnoRPuVhagHd0hNo2jNv8J7z
	U2XnxE4MFg7eT/tpOW3BoWE8URkD+cBhy5AO/C2Br2btIouMCCkSukt9v/L0j9E1a/P/1qF1FOe
	PfPZzhbUT/5jNHh2m806rkk0rwQZ7lZcuB6J/HOCNoDZEAXgxJRu5hEq+tDzizj/rY65zTpCkcW
	RIg7qkgWhlMjdISfVcXTQGRyytn9KhxmZe0U3dKVTTYE5HnqSUWBa0YrW36ABVgpOTdnU/kB1In
	tdBbHlTH4iJ64WxXg5RCIM=
X-Received: by 2002:a05:690c:660e:b0:8b4:cba5:fd6d with SMTP id 00721157ae682-8b660e16282mr50574577b3.66.1796708117086;
        Mon, 07 Dec 2026 21:35:17 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d846besm56081187b3.25.2026.12.07.21.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 21:35:16 -0800 (PST)
Date: Mon, 07 Dec 2026 21:35:13 -0800
Message-ID: <1767f6688c8d5283537b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] proc: consoles: Stop repeating the last console when the list
 changes between reads
To: pmladek@suse.com,
    john.ogness@linutronix.de
Cc: rostedt@goodmis.org,
    senozhatsky@chromium.org,
    printk@lists.linux.dev,
    leitao@debian.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org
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

To fix this, let's show the whole list from a single show() callback, as
/proc/filesystems does.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 fs/proc/consoles.c | 47 +++++++++++-----------------------------------
 1 file changed, 11 insertions(+), 36 deletions(-)

diff --git a/fs/proc/consoles.c b/fs/proc/consoles.c
index b7cab1ad990d..b35867542726 100644
--- a/fs/proc/consoles.c
+++ b/fs/proc/consoles.c
@@ -12,7 +12,7 @@
 /*
  * This is handler for /proc/consoles
  */
-static int show_console_dev(struct seq_file *m, void *v)
+static void show_console_dev(struct seq_file *m, struct console *con)
 {
 	static const struct {
 		short flag;
@@ -27,7 +27,6 @@ static int show_console_dev(struct seq_file *m, void *v)
 		{ CON_ANYTIME,		'a' },
 	};
 	char flags[ARRAY_SIZE(con_flags) + 1];
-	struct console *con = v;
 	unsigned int a;
 	dev_t dev = 0;
 
@@ -65,52 +64,28 @@ static int show_console_dev(struct seq_file *m, void *v)
 		seq_printf(m, " %4d:%d", MAJOR(dev), MINOR(dev));
 
 	seq_putc(m, '\n');
-	return 0;
 }
 
-static void *c_start(struct seq_file *m, loff_t *pos)
-	__acquires(&console_mutex)
+/*
+ * A reader has to get the whole list from one walk of it. Finding the
+ * place again by position on a later read() repeats or skips consoles
+ * when the list has changed in between.
+ */
+static int consoles_show(struct seq_file *m, void *v)
 {
 	struct console *con;
-	loff_t off = 0;
 
-	/*
-	 * Hold the console_list_lock to guarantee safe traversal of the
-	 * console list. SRCU cannot be used because there is no
-	 * place to store the SRCU cookie.
-	 */
 	console_list_lock();
 	for_each_console(con)
-		if (off++ == *pos)
-			break;
-
-	return con;
-}
-
-static void *c_next(struct seq_file *m, void *v, loff_t *pos)
-{
-	struct console *con = v;
-
-	++*pos;
-	return hlist_entry_safe(con->node.next, struct console, node);
-}
-
-static void c_stop(struct seq_file *m, void *v)
-	__releases(&console_mutex)
-{
+		show_console_dev(m, con);
 	console_list_unlock();
-}
 
-static const struct seq_operations consoles_op = {
-	.start	= c_start,
-	.next	= c_next,
-	.stop	= c_stop,
-	.show	= show_console_dev
-};
+	return 0;
+}
 
 static int __init proc_consoles_init(void)
 {
-	proc_create_seq("consoles", 0, NULL, &consoles_op);
+	proc_create_single("consoles", 0, NULL, consoles_show);
 	return 0;
 }
 fs_initcall(proc_consoles_init);

base-commit: 855c33cbf9070ef363e8a9769167e332d41c84f5
-- 
2.56.1

