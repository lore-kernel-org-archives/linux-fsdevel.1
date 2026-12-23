Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000534;
	b=HFOFc3ZvlpPtUcUZlsb+bW78h4Nv5/59+cHSdWNfnKzCRq3YvIlrW0wKdqdT2b0dEpl8
	 3Uuo5hIdNR25DSd3cSDzlZ07XX4CHQJ9yy+IYCW7VlVNYH9nxGC8EReiopLKFftIRMNaQ
	 Sze5YkR4kpD3t1MZEsVDEHy9xOpwgLkpNQFDI3ZuNVd+NSFvfqFxs79oaWSxH3+/lupOA
	 LtxPAYVgQGUUeEA4iPITb8LcRM4O4ZgKToOdm9+LBvwtetqXaRAT2ieXmWLdZB0tdFZLU
	 vVO6r+oJr8pBjhcnhi3augs7MRa7wV6ykoRN24qQM7wKG2yD9dx0/1aYIOopMr0e00A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XZeCrQxi6M+B5V0aZf/oWxqFokG0K0S4G9bZWFJRS+w=;
	b=p7nn9iW0cC4p3N+x0Id+BqcGwMH5wLV5o9ha3DZGae64qNd5K4/hLF+m4QRK6AqzH0XX
	 tNB5D7T/1Db3Y4XrNSUXLcOc9AEM8jR4DVoIpVEwKQftXiuAz0qwYY3x12mJkh0Za2HUj
	 VZkylNjMwTgJmGRHmsIOW08P+ZgOXcM8/wmXVhh2wE8PtPelyJSyhbjxhr7mifVhzFiol
	 GoFPSv2bTgyGFOzpwTkyX2X5fZG1/bOmDoSztlKwQ0Uw5CFpAzPJKAU7nahZKxVR777Gr
	 yE3erG7mrS18WyJL1EPyxgS4o4OoYHl5VZZXEOZxTyXDglJc1nVWbq/wxo3kdqNmQhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P0DyF/Xt";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68285606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 04:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68285606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0DyF/Xt
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1020597c88.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798000533; x=1798605333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZeCrQxi6M+B5V0aZf/oWxqFokG0K0S4G9bZWFJRS+w=;
        b=P0DyF/Xt97OP4UF5RgsLOazGShI9osFlMPlGnVwIsTPCzfiq2xPmrLOraWuf/HUKBI
         HzAn0C7/V9BcRfAzLfkn8889zUXwkNt4T8N6bPPpDv5mK90+wdJKrN7nlHuYhMBWhiPf
         lGCfuhoF50431N95p6Wz0uGxSjyhwOdmO2MuA/yfgAEhTLyATDIzIMrC4WgIQz/fk9x+
         a0xBOhh95BVHM9tSJVzNJZvNR+OllF24OyilPRms2ApbjtjhiPEB2C5UKcjWWpvFOGbX
         bFlE5mLdHcEm3txH3wrwyQhJeUF+T2eKNN154oM9qhqCI4akHvGt5yMToYDy1QN3PDOb
         oHgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798000533; x=1798605333;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZeCrQxi6M+B5V0aZf/oWxqFokG0K0S4G9bZWFJRS+w=;
        b=0wN4a0Mil3k44mrfxhKPBeFqO81WqlpxLa2vS89iA8CR+k2QjBWdtncGE/NhbsmZC4
         fH/gU0glF3C++CymphgTZbHace7VHl6UaX+3EAex+6E38nS4AK6t4p+6ly4xqqgECMRe
         W8HzAdi5RMjKYcLrlvAWa8XiuptGWoosf1Oo7ASYSv21VX+13VPhrYOR3DbeLPy5hlyv
         aGi0ZsP+mas3j3wYQ946OADNRhQU3devdJW6DkmcXr2Sh9x9H39KKBYFYuiIxzp2NwMG
         DMs9IQZdrINlFTSwAI/YafyDpomb+obXaTrJf8g6Ewvgikzyh006XfNCEWcfSErrvb+n
         cKww==
X-Gm-Message-State: AB4q+uEVYKSz49GlIzrepatPdDkOQzXYXb3qH1W5KSzpIJdSVrEW3PFV
	g4W+JXbx+1S16dKrYqnDLksNdaiA+PtDjdL3vWobyOIE++N34eCDe1Y1v1LEWxlG
X-Gm-Gg: AZFdTZeDcwj36CwGzQw++dsTXCB/z5kRkTTjcmPPzZ2TzinuDt605D3BvYRMCtaQMqa
	0+zOu5Lvdb4qrh+qPB21xq1uGoRR/rOZvDc+tew/BRv/KJxELhPBeuHkRF24wYCBCh6rieaJbxm
	v9W3xsCa2ZQyj8LeJFgwDsH3PIB75/c6J3GBBDcKSl01bI+HvErIOftwvNipVaIX69+lGld8T9g
	+Qzu7NnRkKojd3pPWuhEbBWfQqjK9Z6hVTN9CWE+KUxFNuGykr3P+YM0sa8XjHq5SYfVg6jA5SS
	CafZz2ya+vNAAyqTuz+ayTWluNtxq4dCjLQJNlT0yicxtthiUfyqC8jGV90U2bUXZi9DIoe2KL5
	Aggugl/Mu1bmhrELFphIemeH6h5fh0e6e3sUvKASuXW9a9ff8Neu17nFGlbS79VeCFXbpFhPDJP
	uzF0ZpAguHc9Iuq72xEmeVxnxhhTdNmTqo3TZQQcN8VrPP+rANENh0juVs3kmcU1meV5orSGo7e
	N4J2qpxEAjd9aqkzvgNv/BRPNS5Y3sFqtiOmfme9ZcyRc2gpjHpuPOQmg8wEebMnhCaLcS5bSe/
	dJxq5iQAfHDCAcYHOotUkEMzabZEFDiPzmx1cSI50xhVoxzKKvxCx8QzD1xV2sMd5zDpfhCxXfB
	tdJCSf9/pLQRsieLiucfB36QFEHzm/lGEjlL9hzmehbqHl5shk7mBa88DsQ==
X-Received: by 2002:a05:7022:b183:20b0:1c5:b555:1310 with SMTP id a92af1059eb24-1c9b837630dmr3670077c88.6.1798000533323;
        Tue, 22 Dec 2026 20:35:33 -0800 (PST)
Received: from C9P9279WY4 (151.240.142.34.bc.googleusercontent.com. [34.142.240.151])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm36913407c88.15.2026.12.22.20.35.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:35:32 -0800 (PST)
From: Ng Tian Xun <luckilystar08@gmail.com>
To: linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org
Cc: brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	jack@suse.cz,
	hughd@google.com,
	david@kernel.org,
	baolin.wang@linux.alibaba.com,
	akpm@linux-foundation.org,
	Ng Tian Xun <tianxun.ng@bytedance.com>
Subject: [PATCH] tmpfs: Keep NUMA node lists intact in statmount option arrays
Date: Wed, 23 Dec 2026 12:35:25 +0800
Message-ID: <20261223043525.51023-1-luckilystar08@gmail.com>
X-Mailer: git-send-email 2.50.1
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

From: Ng Tian Xun <tianxun.ng@bytedance.com>

With mpol=bind:0,2, STATMOUNT_OPT_ARRAY returns "mpol=bind:0" and
"2" as separate options. Passing the reported options to fsconfig()
fails because tmpfs does not recognize "2" as an option.

The array parser splits the filesystem's output on literal commas
before unescaping the individual values. tmpfs leaves commas in its
NUMA node list unescaped for the legacy mount listing.

Tell the filesystem when formatting an option array and use
seq_show_option() for mpol in that path. This keeps the node list
together without changing the legacy listing or STATMOUNT_MNT_OPTS.

On x86-64 and arm64 guests with three NUMA nodes, all 23 statmount
and listmount selftests passed before and after the fix, with no skips.
The tmpfs policy matrix went from 4/9 to 9/9 on both architectures:
all five sparse policies now replay through fsconfig(). The options
in /proc/self/mounts, /proc/self/mountinfo and STATMOUNT_MNT_OPTS
were unchanged for all nine policies.

Fixes: 2f4d4503e9e5 ("statmount: add flag to retrieve unescaped options")
Signed-off-by: Ng Tian Xun <tianxun.ng@bytedance.com>
---
 fs/namespace.c           | 2 ++
 include/linux/seq_file.h | 1 +
 mm/shmem.c               | 5 +++++
 3 files changed, 8 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index 24c3751203d7266dc8c3a37cdf062afe308148ee..c2b46e3373b9c1781c795e9ba448348b4311ea23 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5877,7 +5877,9 @@ static int statmount_opt_array(struct kstatmount *s, struct seq_file *seq)
 	if (!sb->s_op->show_options)
 		return 0;
 
+	seq->escape_option_commas = true;
 	err = sb->s_op->show_options(seq, mnt->mnt_root);
+	seq->escape_option_commas = false;
 	if (err)
 		return err;
 
diff --git a/include/linux/seq_file.h b/include/linux/seq_file.h
index 834daff48b7da905bab4fe0cd9777b5c2e964946..62af463aceb03ee40253b8d09264787f7f621751 100644
--- a/include/linux/seq_file.h
+++ b/include/linux/seq_file.h
@@ -24,6 +24,7 @@ struct seq_file {
 	struct mutex lock;
 	const struct seq_operations *op;
 	int poll_event;
+	bool escape_option_commas;
 	const struct file *file;
 	void *private;
 };
diff --git a/mm/shmem.c b/mm/shmem.c
index 7eca9d89e8c3fa792daf6da01806adf307ff55d0..078d392539787823caa113b07f5485abe6aa36ce 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2091,6 +2091,11 @@ static void shmem_show_mpol(struct seq_file *seq, struct mempolicy *mpol)
 
 	mpol_to_str(buffer, sizeof(buffer), mpol);
 
+	if (seq->escape_option_commas) {
+		seq_show_option(seq, "mpol", buffer);
+		return;
+	}
+
 	seq_puts(seq, ",mpol=");
 	seq_escape(seq, buffer, " \t\n\\");
 }
