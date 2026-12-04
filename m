Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370225;
	b=LY+J1IsoC8s8zQOGMw3JaZUqx28iSUceYF9+WVhBXmLr8RHkqwWCojH/ZRZDCb8DHXy4
	 xQX7HR3sZuczkAYkaZq30fP3uIz+K3fR9+7LzpHUvjJ4siT1fq25zrs0u1KjJ/se+EyEf
	 VCJgXwc8P0ePtf4VCBhykI5l+XaaefquUnxf4PfBR1aARrPJpXcNMB06N003b9sc1l2nY
	 CaOGcCjxZgCGTJYjX3n4c27bDylF8C9FPTRiIQU5o4W/F7W11LTZYTbUvGBIYt4QzEpn2
	 AQZDK9cSqpAQsMalvtZhDW6KYlJag9/O4Lv9D1lvxNobmi1zI0Op+T4N7IxyTdCT9iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370225;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Cco+cz85dd512EqkxgwaPcMEgMfGLF6Zs3AZa7/jips=;
	b=Lcre7bjaVkEwByiApE5Uqikh/uNZRtsvtKZcDJk3sEhT18UCMZXZgOCTExDvoGBFcik2
	 uUSpMGoUq7nVhDbw7cupMSXmE8xPQop07HjY26H+54JDrRMdp4nUvOyUs4l4N4Lrl4md8
	 9rpaGGkiYzsosj2NtBXU6eW0f5TeNR3Higv0aw2OtLiDEzgZw6YaYAU86DNvO2xRPM8WN
	 Klv/lz1Ia+x+WZh6J17Qyel7BoV7tynqNJS7+W7QADLWBuL9EvWPGzb3QyDY1pEbJqfwx
	 x+gO6sZzZVjpvJQ0HiS587uvRpqL1fUYgpFCj5utHN3stKKMYyHrnJWazP8WOgTaj1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UtDAbal1;
	arc=none smtp.remote-ip=95.215.58.177
Received: from mta1.migadu.com (out-177.mta1.migadu.com [95.215.58.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1C1606A334
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 07:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF1C1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UtDAbal1
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pKxGMsvTDClVdnrm7euEC0cM7ixtszzlQBHHLjDswbE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796370223; v=1; x=1796975023;
 b=UtDAbal1ic788V0CaQZyN4IQr7IONzDXhH6IwXyfzQSKtqM7Xhc1dBcEMDi4wVyY7MrXLp1x
 70jEPZpztXxanemSWYO9GdKiXxGFaM26f1FiTytBFRNL5M5U4pIa8W5GrQNKKM8gepQkFsMb7mN
 9MXCS/ZcwWsYVqCpKBj1e+04=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8a829f05a30027b2;
	Fri, 04 Dec 2026 07:43:42 +0000
X-Mizu-Trace-ID: 8a829f05a30027b2
X-Migadu-Flow: FLOW_OUT
Date: Fri, 04 Dec 2026 07:43:44 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: liqiang01@kylinos.cn
CC: brauner@kernel.org, containers@lists.linux.dev, jack@suse.cz,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 sforshee@kernel.org, viro@zeniv.linux.org.uk
Subject: Re: [PATCH] userns: skip id map lookup for init_user_ns
In-Reply-To: <20261204064759.49001-1-liqiang01@kylinos.cn>
Message-ID: <BE331E0A-4ED5-45C8-B71B-40359C95A22D@linux.dev>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 4 December 2026 06:47:59 GMT, Li Qiang <liqiang01@kylinos.cn> wrote:
>init_user_ns has an immutable [0, (u32)-2] identity map, so every u32 id
>(including (u32)-1) maps to itself.  Return id directly when
>ns == &init_user_ns, matching initial_idmapping(), to avoid smp_rmb()
>and the map_id_down()/map_id_up() call.
>
>Results on 256-CPU Hygon C86-4G (CONFIG_USER_NS=y,
>CONFIG_MITIGATION_RETHUNK=y):
>
>  getuid()                141.8 -> 128.5 ns    (-9.4%)
>  getresuid()             366.1 -> 326.6 ns   (-10.8%)
>  setfsuid(-1)            167.1 -> 141.6 ns   (-15.2%)
>  fstat() (tmpfs)         437.4 -> 413.0 ns    (-5.6%)
>  fstat() (256 threads)   447.3 -> 485.3 Mop/s (+8.5%)
>  fstat() (CLONE_NEWUSER) 437.6 -> 437.6 ns    (-0.0%)

That's not stupidly significant. Well to me it's not.

>
>Signed-off-by: Li Qiang <liqiang01@kylinos.cn>
>---
> kernel/user_namespace.c | 38 ++++++++++++++++++++++++++++++++------
> 1 file changed, 32 insertions(+), 6 deletions(-)
>
>diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
>index cd748e1..dbdf827 100644
>--- a/kernel/user_namespace.c
>+++ b/kernel/user_namespace.c
>@@ -407,6 +407,31 @@ u32 map_id_up(const struct uid_gid_map *map, u32 id)
> 	return map_id_range_up(map, id, 1);
> }
> 
>+/*
>+ * The uid, gid and projid maps of init_user_ns are statically initialized
>+ * to a single identity extent covering [0, (u32)-2] and can never be
>+ * written (proc_*_map_write() rejects namespaces without a parent).  A
>+ * lookup in them therefore returns its input unchanged: every valid id maps
>+ * to itself and (u32)-1, the only unmapped id, is returned as (u32)-1 which
>+ * is exactly the lookup failure value.  As the maps never change, the
>+ * smp_rmb() pairing with map_write() is not needed either.
>+ */

Why this comment length? Claude verbosity.. (sigh)

>+static inline u32 userns_map_id_down(const struct user_namespace *ns,
>+				     const struct uid_gid_map *map, u32 id)
>+{
>+	if (ns == &init_user_ns)
>+		return id;
>+	return map_id_down(map, id);
>+}
>+
>+static inline u32 userns_map_id_up(const struct user_namespace *ns,
>+				   const struct uid_gid_map *map, u32 id)
>+{
>+	if (ns == &init_user_ns)
>+		return id;
>+	return map_id_up(map, id);
>+}
>+

Thumbs up for the code tho.

> /**
>  *	make_kuid - Map a user-namespace uid pair into a kuid.
>  *	@ns:  User namespace that the uid is in
>@@ -423,7 +448,7 @@ u32 map_id_up(const struct uid_gid_map *map, u32 id)
> kuid_t make_kuid(struct user_namespace *ns, uid_t uid)
> {
> 	/* Map the uid to a global kernel uid */
>-	return KUIDT_INIT(map_id_down(&ns->uid_map, uid));
>+	return KUIDT_INIT(userns_map_id_down(ns, &ns->uid_map, uid));
> }
> EXPORT_SYMBOL(make_kuid);
> 
>@@ -442,7 +467,7 @@ EXPORT_SYMBOL(make_kuid);
> uid_t from_kuid(struct user_namespace *targ, kuid_t kuid)
> {
> 	/* Map the uid from a global kernel uid */
>-	return map_id_up(&targ->uid_map, __kuid_val(kuid));
>+	return userns_map_id_up(targ, &targ->uid_map, __kuid_val(kuid));
> }
> EXPORT_SYMBOL(from_kuid);
> 
>@@ -491,7 +516,7 @@ EXPORT_SYMBOL(from_kuid_munged);
> kgid_t make_kgid(struct user_namespace *ns, gid_t gid)
> {
> 	/* Map the gid to a global kernel gid */
>-	return KGIDT_INIT(map_id_down(&ns->gid_map, gid));
>+	return KGIDT_INIT(userns_map_id_down(ns, &ns->gid_map, gid));
> }
> EXPORT_SYMBOL(make_kgid);
> 
>@@ -510,7 +535,7 @@ EXPORT_SYMBOL(make_kgid);
> gid_t from_kgid(struct user_namespace *targ, kgid_t kgid)
> {
> 	/* Map the gid from a global kernel gid */
>-	return map_id_up(&targ->gid_map, __kgid_val(kgid));
>+	return userns_map_id_up(targ, &targ->gid_map, __kgid_val(kgid));
> }
> EXPORT_SYMBOL(from_kgid);
> 
>@@ -558,7 +583,7 @@ EXPORT_SYMBOL(from_kgid_munged);
> kprojid_t make_kprojid(struct user_namespace *ns, projid_t projid)
> {
> 	/* Map the uid to a global kernel uid */
>-	return KPROJIDT_INIT(map_id_down(&ns->projid_map, projid));
>+	return KPROJIDT_INIT(userns_map_id_down(ns, &ns->projid_map, projid));
> }
> EXPORT_SYMBOL(make_kprojid);
> 
>@@ -577,7 +602,8 @@ EXPORT_SYMBOL(make_kprojid);
> projid_t from_kprojid(struct user_namespace *targ, kprojid_t kprojid)
> {
> 	/* Map the uid from a global kernel uid */
>-	return map_id_up(&targ->projid_map, __kprojid_val(kprojid));
>+	return userns_map_id_up(targ, &targ->projid_map,
>+				__kprojid_val(kprojid));
> }
> EXPORT_SYMBOL(from_kprojid);
> 
>

--- Thanks!
