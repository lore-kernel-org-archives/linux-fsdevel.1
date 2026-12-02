Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181395;
	b=vlfEwm3bYDPV6HG9+KoztVvu58NLmTWTMebiyaEaK3a8Blt9oc78Ijg0t+c92sIbvtFQ
	 kEfTnhVU3x0kwUtaSp0Y57CX/fTADZJSG5Fxph90me616Mhgquzeaxju9SSgso9kOJEVK
	 9PkPQjao4rEFcmxpruXHbLocycrWJqeSBtCPvJYfrI/BRRSgTR2tTC+Ch0oeqVhqD4mUo
	 L0BECWCkQhMFrq41KBbTibH4Bd+6iWO+fxULH7zBlluZOh5Go8IZJiLk4l/zmfVqdDiUR
	 RuOr9aWAOQYe0gNwmVNOs0n26dpthfwEpgXqzPYcTim40qVLTABr8UpiT/cD7LWNlLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ch7s84/4Me4Hq0XDZsx2f1RQA9KmpXNpOCo2rWowgx0=;
	b=Z5usUlIL4hvEMLYyAWbPqIjsRcK32RtWuVxelbpo+VQt496xgg3mH20MxCVWMeXXXXBG
	 XgFxT1pRqTPr5i6MQT2JK6Ppd/7c+YJuehXwE1fboeR7xrJrF9bCCeRh+k3RD7KXO4EyK
	 xqNSGBfbbAO3mYfWylYZGC5eyyXts2rP5pui6pvj6Glp/kYILZml5PeEGiq1L8DcSkoAK
	 IBwedLZ7TSD2yLFoVhMuI55tHaRDzXr/dor+si7qyesdFbwzB14kSnzobAZT6rN99oOzn
	 gWjc3DNwcI5XidvpFoI48pz2qi3iZ4/PpYtjmrCUNpn4EbYPQMvgawzD1Q+lb4mJnFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yH9IB64k;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77B760A260D
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77B760A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yH9IB64k
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so7228682f8f.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181393; x=1796786193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ch7s84/4Me4Hq0XDZsx2f1RQA9KmpXNpOCo2rWowgx0=;
        b=yH9IB64k57Sb+/Ur9LE4is9Tp9Ro8YXIR/iCBzXcsrX2sNXgtRKYYV5NASomoep7u+
         Ap7wbZGaWdp+R9WhgRNwDaIbyBTsL7BqkDmxsExyKKhCrWGrGWoEjRb6J1QZ3t6LL7zC
         0O4LFB8rLJF1tYV3SQX7w4o7X2MqJOqAfP5/F9ZibdSHgVXSjTbHf/SM4Ny7HNtbYmNa
         qKrahbqnqWA2VH/WSSFkwrTaaQu11fSo/Z1R8io6p3AL66J96Ekia+ur76iDH1qC/DXy
         EWekc8Twl3YSBwblxIv2X+JuH9vxNNZV2Ru8pvmQtaHaP0CG6EEUj/Qu2wjRxvvK3ncC
         GwxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181393; x=1796786193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ch7s84/4Me4Hq0XDZsx2f1RQA9KmpXNpOCo2rWowgx0=;
        b=z9zC1OE8UZ/413SkZgStMGBJaA8AzwzHdhZHcZdd0EQGK/gA9oJ7qgKnVSUysM2xyE
         LyLn0hFcaDBJ20l7NOGiZJ1ZvoYFrK1nwSP34pslhkk6i+PECly5fDUn4+1gBUs9unH4
         LCwFvlN9B8PPE7b+JLdLfHPWBX3zbD0DsoPhZx8erH7Z7Me6lzrOfLbG94Pl3RvtGPb9
         pYNImIVh+vpAm5pQLDta/4ZeiuHuvn7XQd7sKCfGAdHzwOtkem7e7knShBSfa57mQWMu
         k7q7EBqO/8tfEI1r8pvTyeZGRiW7wgmcuB6+r7eG5fu4uA8QuA1TEEcyQOi2zV23dvxe
         FmPg==
X-Forwarded-Encrypted: i=1; AL+hErFyCGG/cq6ZE9URku3D50v+nc/4LoCDmuU5sZ6Sq0k/adY7rQM6iNJTSK1lkSjHfOI15w7ALWgi9FT/UsBG@vger.kernel.org
X-Gm-Message-State: APuU4Z8NuixHXmXO51EJo4W/Ll2VUVrmvkOHDBlhbD546yoU+J7sEhx9
	qMvdilFA67C1AtI9CbWOZES794is1aA95xaB8cnk6jl2u4mUCv/IIIkq6fQZCx2tA59M+49t
X-Gm-Gg: AZFdTZcGVEYmNWfIolVjhD2Yt94/iqh7+3XP6Z4IBYQI07npxD+ajemcJ30WxmSCKS1
	lvlq3aB3wZZ7cLqU/SEkyO3D5fA0a6lP4TQ9K/rKU3vMRU91WcuYUKEO5csNp1AvxgmdLpSXgGz
	j+cK2A+X1IR9oIpLYx++pyc1ZJvojXN6Kk1qoKg2XIpo75nULIoPW49vqm/dfKb6EHpx10sZ4OD
	EeGznTQ/IE2TlwH/S/bZYEwEQV5x2+teDaDjX/NPk22OBYCguqbzO37nYk9zXn+WaDdr3o7rS56
	U3TT8BXFxn5IQs5kkLhMjkjQ5AXx48MEf9CMsUkdp9V9VlUsuAShHhf8wgjZ9+m3dmyJW5/rWmH
	BiO7fYrplvM0uzMkEab3HfweEP1Qw2fDk5nUKS77Zp8nI0jZ5MyZRQlUgcGbnSG1paC0LiYBPp9
	MRCQWxCoWu89FZh//17rI2hT1KYDlSMX/xcqLyeqUCsLsl5rIS6bsDi0x3hriyXf/2iisycXC9t
	JDNXJPGV4SAA33/dn5W+S7PZtlO1MYtewyMlTZUdE1r9I5B8W6dWHn0UoBYw2nv9lS78wVnSy1f
	eVQrfcRfI4NQ/Ode5gOSvscSWOcCTxLH/x5HUg==
X-Received: by 2002:a05:6000:2883:b0:4a7:a52f:a2be with SMTP id ffacd0b85a97d-4abb3678d88mr66997220f8f.13.1796181393265;
        Tue, 01 Dec 2026 19:16:33 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:32 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Kees Cook <kees@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 21/22] coredump: Use PAGE_SIZE_MIN for the zero-fill buffer
Date: Wed,  2 Dec 2026 03:15:24 +0000
Message-ID: <20261202031533.1665444-22-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot size the static zeroes[] buffer in
__dump_skip(), and some fs code must be reworked as well.

In __dump_skip(), size zeroes[] and the chunk length with
PAGE_SIZE_MIN. This is the old PAGE_SIZE when the page size is fixed;
PAGE_SIZE_MIN is preferred over PAGE_SIZE_MAX to save memory.

In binfmt_elf, turn the #if choosing ELF_MIN_ALIGN into a ternary
expression that evaluates at run time, and define elf_format with
DEFINE_GLOBAL_PAGE_SIZE_VAR() so that its ELF_EXEC_PAGESIZE based
initialiser can be deferred to boot.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/binfmt_elf.c | 11 ++++-------
 fs/coredump.c   |  4 ++--
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/fs/binfmt_elf.c b/fs/binfmt_elf.c
index bf7f8f47548d..9adec104a211 100644
--- a/fs/binfmt_elf.c
+++ b/fs/binfmt_elf.c
@@ -79,11 +79,8 @@ static bool elf_core_dump(struct coredump_params *cprm);
 #define elf_core_dump	NULL
 #endif
 
-#if ELF_EXEC_PAGESIZE > PAGE_SIZE
-#define ELF_MIN_ALIGN	ELF_EXEC_PAGESIZE
-#else
-#define ELF_MIN_ALIGN	PAGE_SIZE
-#endif
+#define ELF_MIN_ALIGN							\
+	(ELF_EXEC_PAGESIZE > PAGE_SIZE ? ELF_EXEC_PAGESIZE : PAGE_SIZE)
 
 #ifndef ELF_CORE_EFLAGS
 #define ELF_CORE_EFLAGS	0
@@ -93,14 +90,14 @@ static bool elf_core_dump(struct coredump_params *cprm);
 #define ELF_PAGEOFFSET(_v) ((_v) & (ELF_MIN_ALIGN-1))
 #define ELF_PAGEALIGN(_v) (((_v) + ELF_MIN_ALIGN - 1) & ~(ELF_MIN_ALIGN - 1))
 
-static struct linux_binfmt elf_format = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct linux_binfmt, elf_format, {
 	.module		= THIS_MODULE,
 	.load_binary	= load_elf_binary,
 #ifdef CONFIG_COREDUMP
 	.core_dump	= elf_core_dump,
 	.min_coredump	= ELF_EXEC_PAGESIZE,
 #endif
-};
+});
 
 #define BAD_ADDR(x) (unlikely((unsigned long)(x) >= TASK_SIZE))
 
diff --git a/fs/coredump.c b/fs/coredump.c
index 82ef9d115999..e9658771c217 100644
--- a/fs/coredump.c
+++ b/fs/coredump.c
@@ -1442,7 +1442,7 @@ static void dump_end_record(struct coredump_params *cprm)
 
 static bool __dump_skip(struct coredump_params *cprm, size_t nr)
 {
-	static char zeroes[PAGE_SIZE];
+	static char zeroes[PAGE_SIZE_MIN];
 	struct file *file = cprm->file;
 
 	if (dump_sparse(cprm)) {
@@ -1460,7 +1460,7 @@ static bool __dump_skip(struct coredump_params *cprm, size_t nr)
 	}
 
 	while (nr) {
-		size_t chunk = min_t(size_t, nr, PAGE_SIZE);
+		size_t chunk = min_t(size_t, nr, PAGE_SIZE_MIN);
 
 		if (!__dump_emit(cprm, zeroes, chunk))
 			return false;
