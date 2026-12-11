Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952833;
	b=OxDQaL8b6HK11E5leV2vBo1XO6o7GPTeWE+SpEEdnfrkgg+IHL9dllh8jam/qR3UGpdm
	 y3Z1MOuJQEqvHLg+d0bmi6Y5bWEYeU5D5VwY8O1V7WkqmzS/PljfqkhzQON9JX9ao9Bh1
	 8Tpu6jlxh0yxtbiI94OR8Kfw/4ir/OiHnYRXJApxjhjNrXX8ipQm6LxPwA1rOwAFsTMC4
	 4XSH4COR8zTZA5g52BIYK4n7jrqfKgF1kKSYQ2ijKBvrNXxrKdj4hkwl844sz7RJ/5ilm
	 Tw4PNut1RL+lxBA48zR0GVsv4MYIzfOKUBjh05baarscjIC8Af6Z8fyhZ/qo4U7UAng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UMLGeSUOIeobTd7ht62Y5dU0851AAbdGpMkGLtZ8E/A=;
	b=qeiaWT5P79Q25ggNMjmFCkoFSPLr8Ap4JtAq0A/tg0efMHgWZNqARn0+HfTgjlOqC//y
	 rk6FaG+cG6rjvzEl0DEwz9IleOBJx6xl8q71Tek+6DJAmzmBvk3hBKt1fOkwiItsU90bB
	 Zle61dM81PSJ1ti6AgnB0fxv23AHLGGNNm+MNVF7tWklYxV2bfucxMQvU2ZEj8kFo+s8K
	 cgaegY6lu8pAv5Y19HJiwosyLx29NeCb5uZexg35q/Q3UuJNwd+BUxWzj72dshQZRIqf6
	 EGDrWsHynb1b4/RI37kwsu8bD/m/XvgOvc/BK4Gvals4Hs+b1Ug+c1kXsX2/W4YR6/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R8H+pqgj;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F3A606A329
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 01:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F3A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R8H+pqgj
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4ea2c058e67so611429b6e.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 17:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796952832; x=1797557632; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UMLGeSUOIeobTd7ht62Y5dU0851AAbdGpMkGLtZ8E/A=;
        b=R8H+pqgjBb+rgGjfL5DUcY93Q0CAxVVlVtINc+WPGPgmOuutZnBDo+VBcmqlx3Tzqc
         ZtG9Tnth/18gQYNYXSx1MJB1+7OQTGOiSYQO971v+CYrY9gTnF7qdnEtEubh0mlgDM08
         KJ5JqJAjBbZa3wELCoTeFGEACuW+4hXY8cth230QwuCNRc2kUZXFlaRunJsJFO6B0LnB
         v2iw4juH1K2wWGSEjhZGpL7G403dEfiXCVtA1OtFIH4s2wWjuUEA8LmT2CCqW22cKgD/
         Fejx6CZCozRYOSaKdhvLgYVmDH2KiH6ncacJoGUKv/3CTnYgagMWZyhLjAtkz8hfm7u5
         ZsRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952832; x=1797557632;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UMLGeSUOIeobTd7ht62Y5dU0851AAbdGpMkGLtZ8E/A=;
        b=XkAPE8jKTGiWOFQMCRJ0j6+Qlj+QsLJa+8JAo9WX196LYx9UJTxq79mahVrZ4UUfmK
         F7mq5yrzzpGKY2a2TSvlgz8JLESVJ1ar4nONweM+TLQtXtPKT2Ua6UlrAWpNzJfjU6yk
         tLw0A34k2sZnWEBTq8066HzuNgEd3ptVjJ3rvimwycs2uN1uE96a8ykza6d2H/LDi3Ix
         2UBN4KzvWJywjjC67sPkbeF4t8StTMCG7/iVtsCgHmUjMKHk3lU2HNMGCTJOubdYX8dp
         G8vHKOPqNKHDtQZQbtx6YcgkoFZAol0yimyP6Xdf3m1NToBbwkh/OXxQeS+M69R1vO4p
         DjDg==
X-Forwarded-Encrypted: i=1; AL+hErEfEL7aibezLrFoTpL4MCk9xJy1m+69CVQ9Y11kJpm1FOev6HzQWgEU9ccQoerqejUlqUqWJFK9M7PpQzOC@vger.kernel.org
X-Gm-Message-State: APuU4Z/Du+dNza/HH5H24PDfEZYOO1bvnPp65o6QlWvH1dvhGIaoP8cG
	xD3jWHkW5iUi/amvAOQwcwBK8mRGleKch9xMZZiXxFNjnuWwG/mB/sagZx+j0IWpeLwrirLgiZs
	mUeg+y6z3ykzbgQ==
X-Received: from iocou8-n2.prod.google.com ([2002:a05:6602:c308:20b0:9c7:67b2:21c8])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6710:b0:567:fd8f:403b with SMTP id 5614622812f47-57fc632b575mr1396383b6e.42.1796952832196;
 Thu, 10 Dec 2026 17:33:52 -0800 (PST)
Date: Thu, 10 Dec 2026 17:32:15 -0800
In-Reply-To: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211013215.2443888-13-wusamuel@google.com>
Subject: [PATCH v5 3/8] bpf: Add bpf_kallsyms_query_name()
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

KALLSYMS_QUERY_BY_NAME, added later in this series, needs to find a
symbol name or prefix across BPF JIT symbols in one pass.
bpf_get_kallsym() walks bpf_kallsyms from the head on each call, which
is O(N^2) and can trigger rcu_tasks stalls and timeouts.

Add bpf_kallsyms_query_name() to scan bpf_kallsyms in a single O(N) RCU
pass, matching existing kallsyms linear scans.

Acked-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 include/linux/filter.h | 11 +++++++++++
 kernel/bpf/core.c      | 25 +++++++++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/include/linux/filter.h b/include/linux/filter.h
index 4f0cd67caccb..e82de30f883b 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -38,6 +38,7 @@ struct xdp_buff;
 struct sock_reuseport;
 struct ctl_table;
 struct ctl_table_header;
+struct kallsyms_name_query;
 
 /* ArgX, context and stack frame pointer register positions. Note,
  * Arg1, Arg2, Arg3, etc are used as argument mappings of function
@@ -1572,6 +1573,9 @@ int bpf_address_lookup(unsigned long addr, unsigned long *size,
 bool is_bpf_text_address(unsigned long addr);
 int bpf_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
 		    char *sym);
+int bpf_kallsyms_query_name(unsigned int *symnum,
+			    const struct kallsyms_name_query *q,
+			    unsigned long *value, char *sym);
 struct bpf_prog *bpf_prog_ksym_find(unsigned long addr);
 
 void bpf_prog_kallsyms_add(struct bpf_prog *fp);
@@ -1629,6 +1633,13 @@ static inline int bpf_get_kallsym(unsigned int symnum, unsigned long *value,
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
index 0b8456f2dce9..bd46465ee639 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -834,6 +834,31 @@ int bpf_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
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
2.56.1.987.g2ec0ab4260-goog

