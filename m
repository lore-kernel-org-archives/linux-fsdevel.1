Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170534;
	b=g7J3ZrlNiv8l+jCIrfXkT17ZtTRxQtwKBK92l7fm92EaCklWsDNciXAQZq5NAIfI3CD4
	 4+Iux7wDDNvXrSMnws9N70M4pgyjYnEabjW1XyDMjOcbpr91E8u96wuJvqyotHYDD24CA
	 zeLP0SF93u+yzIyuiEAIsLuO9v0jSODNLqLGaL7Hvp92PFwmun6ZUNuxkdFetKec3TBuG
	 sN0U0Z3NrvvQ0uPjnsMM1qmzL53eF+g+4KvqtnMO6m8o+d8ccX/1ShjtTJWbqRofPTvdM
	 zYc/yMg55+X1QgKQsAt9lQkAEIinU9IWj9OI24zzUo0DXFrD4PSOobkJv5L6FPcSNfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6yHHQ/qAd9xPpsIcSo0PfHdr8Pud1p9W/05R5Y36cpU=;
	b=U0nJARcsG/Ypu5GC9erA2MQjvYR5nRGUr19GEKt9RjRymTxUxPQTc8saRbJC+pxbopcx
	 xKhoNxpAghMLL3pBx7t2SzzxZpIF60U1Mi38HRRHaTTd7zoRMIL5UkSNRys2YkC6MTTWX
	 0X/tehM1i4G6uFOOmhVzYbBih637M5eOAhdCFgrmJBQZn8oc7DcCfgRkJmRJUr8rapkrU
	 sPtu9zFNeQhMPuQlNvUW6VkNI/dNc5lvA9MuVJ5+Hg7H7KUIFVBNqwB+b1URgNq15WOaM
	 VZZ5OaOzUhPNvsTFQ6osd3xQMNqKUlDNXWkgTwu4JApZWxXeWwgxyNyAUsTnvhzAa8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lmbcQ+Th;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1323606A322
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 00:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1323606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lmbcQ+Th
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5727b04b81eso7784445b6e.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 16:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170533; x=1796775333; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6yHHQ/qAd9xPpsIcSo0PfHdr8Pud1p9W/05R5Y36cpU=;
        b=lmbcQ+ThdUgYG5nn+aH91KvVfNZX1bK4GRcTQ0dmt0nB8lUbbku0mGEeiYb6gfKHi8
         Ru/NIdKpwo1m1wY/rENdE6frOwC58KRDPI2iGyTj5eue1d1JOudVd91G6r2nSgrvKiZr
         2H0MTwfhFRvhpHR9z0A2dTsJnSxb1DQQYO+3hX0aF2gIitFo5yS9RY+rF6TZ1EjtA8BY
         MZENDE9tEpObQekiE1zSlQ3HSZJdNqPmBF8Shi1339FCToggJ0DrzANyFZRxV/girokd
         lasR3ceaUiah77j/oX/hb9N2N0bvL2h6H8KrVoAnftZukDLfB31UxI6HFWLWozuByAaq
         oolw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170533; x=1796775333;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6yHHQ/qAd9xPpsIcSo0PfHdr8Pud1p9W/05R5Y36cpU=;
        b=IglVaI4OVWeP25byRUNX38W9wahoaI2svwj59oNWg5f9/6hEy5OI+T/SbvmikDtiao
         2aF1toj+EaciWAETV/t1k7yjIW/Bk9j6v2Rdx6glcHfNIqYMV2FtG9GGHrU0GOUYKF6Z
         KYbR/mv4qPmGKMbbmDmI+Zm3T/183ncaAKoUiEqjB/HXw3mxxIAHO+V38xs3rS5U2wvO
         rAa8ow42jaTUFKZDYozd8VBYrMRfvcHce+w2cUUYAdMy0X6QywqSHD8BmGl0LGPmVyqB
         J971BDIWpL64Kvp+jPgsetxlRsnVktxKAGHncJ1sQgElFLNxGyUZFMgT1Fx6PNn3eQic
         y7eg==
X-Forwarded-Encrypted: i=1; AL+hErEvXQRQbUvbFnp1jTBMIKHCg0aSVFxEomcKHlBHL559dzeOxLCJbs9Ap1SvKlhvwaIiB7awHyUiS7tI7Rnd@vger.kernel.org
X-Gm-Message-State: APuU4Z+gNiW29HUx8nKhQ6TwOv/kxm0iXlyIZ2+Ocg+b9myH/CBFx/G/
	X9XxJDhyh1Oyvgr5roCrm3ob5qRIz9NPZ0RXsvw3ET4SXbGRT5GwMXYLhyhMnk5scToC8ToqfsD
	oLeDGJV6Cd8y8fA==
X-Received: from oibkm20-n1.prod.google.com ([2002:a05:6808:6694:10b0:4f5:3dd:a0bd])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c3eb:b0:4b9:e5fa:8a17 with SMTP id 5614622812f47-57a0a913526mr37746696b6e.28.1796170532544;
 Tue, 01 Dec 2026 16:15:32 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:44 -0800
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001344.2721429-15-wusamuel@google.com>
Subject: [PATCH bpf-next v4 03/10] bpf: Add bpf_kallsyms_query_name()
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

KALLSYMS_QUERY_BY_NAME, added later in this series, needs to find a
symbol name or prefix across BPF JIT symbols in one pass.
bpf_get_kallsym() walks bpf_kallsyms from the head on each call, which
is O(N^2) and can trigger rcu_tasks stalls and timeouts.

Add bpf_kallsyms_query_name() to scan bpf_kallsyms in a single O(N) RCU
pass, matching existing kallsyms linear scans.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 include/linux/filter.h | 11 +++++++++++
 kernel/bpf/core.c      | 25 +++++++++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/include/linux/filter.h b/include/linux/filter.h
index 06f128632d5c..70ecce4f1a8b 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -39,6 +39,7 @@ struct xdp_buff;
 struct sock_reuseport;
 struct ctl_table;
 struct ctl_table_header;
+struct kallsyms_name_query;
 
 /* ArgX, context and stack frame pointer register positions. Note,
  * Arg1, Arg2, Arg3, etc are used as argument mappings of function
@@ -1684,6 +1685,9 @@ int bpf_address_lookup(unsigned long addr, unsigned long *size,
 bool is_bpf_text_address(unsigned long addr);
 int bpf_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
 		    char *sym);
+int bpf_kallsyms_query_name(unsigned int *symnum,
+			    const struct kallsyms_name_query *q,
+			    unsigned long *value, char *sym);
 struct bpf_prog *bpf_prog_ksym_find(unsigned long addr);
 
 void bpf_prog_kallsyms_add(struct bpf_prog *fp);
@@ -1741,6 +1745,13 @@ static inline int bpf_get_kallsym(unsigned int symnum, unsigned long *value,
 	return -ERANGE;
 }
 
+static inline int bpf_kallsyms_query_name(unsigned int *symnum,
+					  const struct kallsyms_name_query *q,
+					  unsigned long *value, char *sym)
+{
+	return -ENOENT;
+}
+
 static inline struct bpf_prog *bpf_prog_ksym_find(unsigned long addr)
 {
 	return NULL;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index facb0d6d2e8d..9f7ad6597d89 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1113,6 +1113,31 @@ int bpf_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
 	return ret;
 }
 
+int bpf_kallsyms_query_name(unsigned int *symnum,
+			    const struct kallsyms_name_query *q,
+			    unsigned long *value, char *sym)
+{
+	struct bpf_ksym *ksym;
+	unsigned int it = 0;
+
+	if (!bpf_jit_kallsyms_enabled())
+		return -ENOENT;
+
+	guard(rcu)();
+	list_for_each_entry_rcu(ksym, &bpf_kallsyms, lnode) {
+		if (it < *symnum || strncmp(ksym->name, q->name, q->cmp_len)) {
+			it++;
+			continue;
+		}
+
+		strscpy(sym, ksym->name, KSYM_NAME_LEN);
+		*value = ksym->start;
+		*symnum = it;
+		return 0;
+	}
+	return -ENOENT;
+}
+
 int bpf_jit_add_poke_descriptor(struct bpf_prog *prog,
 				struct bpf_jit_poke_descriptor *poke)
 {
-- 
2.56.1.911.g883d8bcb20-goog

