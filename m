Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170559;
	b=sIpwQX+KhJraSAQmkb2DjuO/CDXhsZDcOQ9a6FcJYMct4heXEn1hUqD2s0Bv4BB4NBWu
	 aNYruxtcyFqNDVZWuZOL7qTRohzoQliTFa2Sww2kpaHN6ezmWNcAy3tMApB4GouQ6QYHj
	 DuViaZI7b64OQgkrTdZ9jJUGWZBwlk0ZOKN+3iAqEBh3da2o/Qs/9QVUhADI+6BHRAmxr
	 IH6dxiolvi8cwhGqaxZCpMBkc0fxYdWnpeA2yjFhESLTqx44iaCSHui+fnW95lzbQUzvy
	 srxebYq1feSwbh7uVH4VWVAynTqUk6U4qFYCPkG+c6DH27pp0EVsU8AYibHD2woyK8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=htDCqT5lFJPQyG/9gK/5DwA0jchioCdhBA97W/vC7C4=;
	b=HdM6MAVIK2KZNKJKAR3YHjBkoB6Z4HX/WzvI5/JD0Vtm4xIvT4iNR4zsPG74NMQdj7kO
	 I1oc7yFQ5WnB07uhZYO2NBfgV/rvpLPs15/6W3ijiSBSmiLGuk5XhCtEtJn4Di6l2apC4
	 Gl6k8tVBYVfvW5jKthiXhhdYpU5LyhEbmCaPvk0aQMO9+5BXkrRmeYzUsVItaJ5Fzvw9g
	 HrV++4gPXSY8oDF1TdrolqSaLv3FNsED4XrR2hxqFdUzdLzAIvXu05iffJvKfIAkLHpeK
	 OL/FXd+aFIBdWtz8+HGPmBkRz8znt1PawY+19C0ZvYQp5CZhbWIcTLosUN6TFt6fOag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pkh8w2c9;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33E2606A329
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 00:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F33E2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pkh8w2c9
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57ea02bd004so3433384b6e.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 16:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170558; x=1796775358; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=htDCqT5lFJPQyG/9gK/5DwA0jchioCdhBA97W/vC7C4=;
        b=pkh8w2c9VfSTd9Wwr516OeDaZMFVxRbTLADA6KiB71EPZtxnAGqEgWG2VgmTOCuT8N
         WUGRuyo+BB7fXEx5JeGpsBmPVAR5Nh2qtK4n6lSALrVRUZlFtuVMcVCY/VioLiwxk7+H
         BtLBKHhcwXoYaUNBxC7iyRAkgOL5jja4meWj9a4VIZLXtdS7RinhdBkWNZZ0WemB6HCr
         e7pik4JrLwsCiEIdengXRGFpEZQXb8oS9dfRqRdd+d+lEqAqqRhnmcqNHOgV79Fm5MuC
         0a1j6NBf3EOEU+RiuQinBcqcMfxTBaRe6Kw2UxDpnNUmDQwplD11+m6021npPT6RkkvQ
         BPUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170558; x=1796775358;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htDCqT5lFJPQyG/9gK/5DwA0jchioCdhBA97W/vC7C4=;
        b=mhB/j+5MRUxksriHSeeu9wFnuq4EL79FPWqy1nuYWN7K0/2+YiWMnD1+E01ac4JYvO
         VPRAYcbjN2YeNpBfmPYnfbwiAT/pnGm9oXrQ1VDV1asmLNDKu6fWmRZHzaDMlZmJiT/l
         afD1sFqgf5iBIXyRY4KplN4Zk6qaNVYhDz1BGTUdDWHOTM49Vg47E2oXYnXjV6mQ2dG5
         F+iHhhdKexhW7Gie/isjysozxu3IfO57sxr5hyjqQVsFEUZRmv29ofOEzvx0RYBaZvog
         CRsC9x0AUHCChpw6t0ZIqk10wzaoUURJZJK5Us+aVYUMj445MJc2Qp6bmobzvaZlW853
         33Mw==
X-Forwarded-Encrypted: i=1; AL+hErGgHNJ5MIv5YCDOPKJneN6CzLzhURublzOqmLA5bcUaO6GbKm6TzwEBTyhcFoeTloNxaXgzC6Mq52+hho4y@vger.kernel.org
X-Gm-Message-State: APuU4Z/8nR07nglLq6542Zl2iXwL3p/osUe32XGZdLGj3V26N3Civ7xF
	oYw2XAC70p/5Oun5iA/pVmjX7gmHbpOP3Rqk3mUHtovf1dq565JfkQE5Vr2bIdM+tqyRoCGgwQt
	fFwJ9smSIQDbBEA==
X-Received: from oiya23-n1.prod.google.com ([2002:a05:6809:2017:10b0:564:6be:d013])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6412:b0:574:17be:1add with SMTP id 5614622812f47-57a09c0fbe9mr39225258b6e.14.1796170557651;
 Tue, 01 Dec 2026 16:15:57 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:48 -0800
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
Message-ID: <20261202001344.2721429-19-wusamuel@google.com>
Subject: [PATCH bpf-next v4 07/10] tools: Copy KALLSYMS_QUERY_* definitions to linux/fs.h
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
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Copy the KALLSYMS_QUERY_* definitions from include/uapi/linux/fs.h for
the proc selftests.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 tools/include/uapi/linux/fs.h | 58 +++++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/tools/include/uapi/linux/fs.h b/tools/include/uapi/linux/fs.h
index f0a26309b6d5..302e74ed4c39 100644
--- a/tools/include/uapi/linux/fs.h
+++ b/tools/include/uapi/linux/fs.h
@@ -567,4 +567,62 @@ struct procmap_query {
 	__u64 build_id_addr;		/* in */
 };
 
+/* /proc/kallsyms ioctls. -EPERM if the opener cannot see kernel addresses. */
+#define KALLSYMS_QUERY_BY_NAME	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_MAGIC, 48, 0)
+#define KALLSYMS_QUERY_BY_ADDR	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_MAGIC, 49, 0)
+
+enum kallsyms_query_flags {
+	/* Match query_name as a prefix. */
+	KALLSYMS_QUERY_NAME_PREFIX = 0x01,
+};
+
+/*
+ * Symbol returned by a query. Each buffer pointer and its *_len must both be
+ * set or both be 0. When set, the kernel sets *_len to the string size
+ * including the NUL, even if the buffer is too small and the ioctl fails with
+ * -ENAMETOOLONG. The module name of a vmlinux symbol is "".
+ */
+struct kallsyms_query_sym {
+	__u64 sym_addr;		/* out - start address */
+	__u64 sym_size;		/* out - bytes to next symbol, 0 if unknown */
+	__u64 sym_name;		/* in - user ptr to name buffer, or 0 */
+	__u64 sym_name_len;	/* in/out - buffer size / string size */
+	__u64 sym_module;	/* in - user ptr to module name buffer, or 0 */
+	__u64 sym_module_len;	/* in/out - buffer size / string size */
+};
+
+/*
+ * Find a symbol by exact name, or by prefix with KALLSYMS_QUERY_NAME_PREFIX,
+ * in the entries of /proc/kallsyms, except undefined module symbols. vmlinux
+ * matches come first. A query_module of "vmlinux" selects the core kernel;
+ * any other name selects that module's symbol table, excluding freed init
+ * functions and pseudo-modules ("bpf", "__builtin__*").
+ *
+ * Each call returns one match and sets pos to its position, even on
+ * -ENAMETOOLONG. Start with pos 0 and use pos + 1 for the next match, until
+ * -ENOENT. Use pos only with the same query. Matches can be skipped or
+ * repeated if symbols change between calls.
+ */
+struct kallsyms_query_by_name {
+	__u64 size;		/* in - sizeof(struct kallsyms_query_by_name) */
+	__u64 query_flags;	/* in - enum kallsyms_query_flags */
+	__u64 query_name;	/* in - user ptr to name or prefix */
+	__u64 query_module;	/* in - user ptr to "vmlinux", module name, or 0 */
+	__u64 pos;		/* in/out - start position / match position */
+	__u64 sym;		/* in - user ptr to struct kallsyms_query_sym */
+	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
+};
+
+/*
+ * Find the /proc/kallsyms entry that covers query_addr, or return -ENOENT.
+ * ftrace trampolines and kprobe pages are not resolved yet.
+ */
+struct kallsyms_query_by_addr {
+	__u64 size;		/* in - sizeof(struct kallsyms_query_by_addr) */
+	__u64 query_flags;	/* in - must be 0 */
+	__u64 query_addr;	/* in - kernel address */
+	__u64 sym;		/* in - user ptr to struct kallsyms_query_sym */
+	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
+};
+
 #endif /* _UAPI_LINUX_FS_H */
-- 
2.56.1.911.g883d8bcb20-goog

