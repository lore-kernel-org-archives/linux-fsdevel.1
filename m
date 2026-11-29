Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916465;
	b=nHpD0NEDzzNjwvt0U/HH5clyluPhZK0qHMNkeOI41nF8nlCRd2GBbb8dLZFKB9zZpLH5
	 r4LkLh1po4H1fjjMw/T1PP0ZjptCtdCMYJ9++mJxYuPkykAYNmeQiheDaiLymvd0rGEGj
	 54sHOB9lSLsT1pEMxB7D2GUN6eTxv0LilxPvm6lo5c99izucGjO4myrPzYNeu30T6Nq1u
	 yamuSysyTovVud+4fMLxYogN9RgNdwtGm8K3TEV/6FMNW88IAQERm37/jcq3rJ89ApdDn
	 NqCeP8Ao+scLnlp6YYuUS8v97y4Agegp44MOpdwF4SXH0Zm+rT9HNHtoG4zFbcsRe+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=siIK00OFKZAieSP9W1E6xIqyTZ+EBK84xeBvPccINV8=;
	b=K21gGB1n4tvR1f2xNpz8KRk96M1004brNgBR6GJd/INJQdyYlb+cg9Wv1/V+Zh+3NIS7
	 AsMbdA6tfDNOObSZUiqt+tGqUTpyeM1EP2s4IladolBMUnqq10N295tpAwUlgoLr8qYev
	 IpvRqM2/RPxir/OKxa3wo0pWhu5lwwfMbG73K6jVE7QkTaqf0ReZcLA+cUc1bRcbnh57a
	 Vvcb890e4k0NE4Gi37UfP20GSG2bc2HQ/ouN5gmCAg7DQJ6b8HPcrBxv6jUdJ/33aAx2W
	 SEOxR5+MO1J4vi+3Jon8sHwFYAIHz2RBO3OPUiikPfBoRBEaIWfLABCQsEeHBb1Hc7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cysdU2IJ;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDF5606A323
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDDF5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cysdU2IJ
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55c48582654so103952941cf.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916464; x=1796521264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=siIK00OFKZAieSP9W1E6xIqyTZ+EBK84xeBvPccINV8=;
        b=cysdU2IJKQTgbuyyh22Hx9/bWnU7qiZhbx+ZmPrKlWqbuZC2lhPgI/7RT7G0W1Juw9
         WaHMgClec8lyd315JlgroOCo1sKzrgldR30IJ+Amj+R4vgFmW5vIPtoUMAK/mXYssFth
         Nq6kQ+YWxZCb1k/FC3XiPaTcA7mEKtekfOfiDTg3gy9ZjwG0w0L0WxGisna1crqK4Ii/
         wXlCyZrP1it4ghHslcZZCZNX1hCYE7WsWEpxX7jtMWKmRrAyscDCAewxCv+GWfjCafDF
         8Op9zgSmIMjHP8vyVEHLA+ZaDLZ5MtRngJvGPTmhxLX6Nbc0E5wdbvz0paK5LseEtKIc
         ed1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916464; x=1796521264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=siIK00OFKZAieSP9W1E6xIqyTZ+EBK84xeBvPccINV8=;
        b=cnDPta35YaJkD2ZV+pnUlF83LTxd6F85o5s2VONb7woBvLsofxAjVPIqS09VXGirNZ
         j7f3rIPSFr1spmeeTEVbWNLODUaMLjrV9OxuJ+kNm/QQQlPQpTr8HJNXrJT3/p1PlIAX
         MTDJhRCEMvlmX54JCrqsh4hbVfHy0UXiAlW+BYwx4MXoPsuMd7nXJb9zpg0kbNABQ5Kw
         rf6tejEA7DR+A0Kh1ezyAyA4uU3gMF/KFu9GyXhkYqz5i+/RQiGTNeWf7yzzL2rCmHvY
         YBn8fRZLa7iqe9VKo3jLevlemqPr0xg/QdIND8tcoLERAvI/gN5bLnr4B5njPEQ4RRk0
         RVAw==
X-Forwarded-Encrypted: i=1; AL+hErF2Hs1mXbJiNfkV3v6QaNTbRkxlEYURUUO7GaFdLpPgrNTcx5UQYvm5qknJsXAOXpK11+zjjS2jySIjY3U0@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZwVS+77Wl49Tb5Fx7o/I1TdRtfMgugCZb9rwL7H9WOqwzLI7r
	A9ta1rWxo/Br4oJ1+dbR+MJACQfI8f/6JAK5pjTBxDynwU/Jv+x2Rxw5
X-Gm-Gg: AZFdTZcV8PEErsYzkPqTWwBYzPI6BpdlkrqD0IoIol2W69CypLkuBaGkj2gNFcaqEDZ
	Q8CsC04Sl5u/Y+EE1F7XtTbQp+V0NLQIMcX4AC2gxP5jLjoKMEco1bGQD0o8c8L+EiIFzAyrik6
	vyEfKio67AmX512vLLvGT4GTAYYgJnoUYV2OX8x91cy7zYceNiSHCEJzOzUoxtR4Jl9do2s/2J7
	A3hWyvgnG7e6w79D2UYYsQl8aL86UyFKDGYjq9tvMIQ17TnUBYK6tCZSIV2qgeJeFB4neDVYmhs
	iN9VXz6eU2QHPaIOgENXvFuEbrlJyHLB/hnO8i+JVEtuW8TTr7WtsOvIe/tl9s2fT9rUWFxq000
	aGAYxBBlGp7HwnsCIRwJK366MrvUDZcdvNtUJyQabfRZ7tGYVqwZt2wPrfafk8Zi+6mNLcimMDS
	4uRjAxqc7Sj9dNjAUAuWytptSSmOZ59AIUd9S67unARPSaTx+ds+RoQWfOyloM1baoi2wAuTJ4t
	xJ4bS2V51+goggOqIkuC6rwb7NvoQqOhgam5ac0dyMkjlrG1TfPDzb/a4zIpzi+sXDhnTvBNPwM
	FbR+3dq4UbnogteLilUEBIR1/GxecRuFngHKU/61xxtkHxEhRLzMXiyM0XeurzxKs/K24cqRX1/
	IeXJl
X-Received: by 2002:a05:622a:64f:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55d76ae7fbcmr557907181cf.46.1795916463766;
        Sat, 28 Nov 2026 17:41:03 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm243533161cf.3.2026.11.28.17.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:03 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Kees Cook <kees@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Alexander Aring <alex.aring@gmail.com>,
	linux-api@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] uapi/fcntl: fix the syscall name in the AT_EXECVE_CHECK comment
Date: Sun, 29 Nov 2026 04:41:01 +0300
Message-ID: <20261129014101.57272-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The comment calls AT_EXECVE_CHECK a flag for execveat2(2), but no
execveat2(2) system call exists.  The flag belongs to execveat(2): the
commit that added it is titled "exec: Add a new AT_EXECVE_CHECK flag to
execveat(2)" (a5874fde3c08), and fs/exec.c, security/ and samples/ all
name execveat(2).

The header is installed for userspace, so a wrong name sends readers
looking for a system call that is not there.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/fcntl.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index e43e3de3e9ee..faa63d0b60d2 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -187,7 +187,7 @@ struct delegation {
 #define AT_HANDLE_MNT_ID_UNIQUE	0x001	/* Return the u64 unique mount ID. */
 #define AT_HANDLE_CONNECTABLE	0x002	/* Request a connectable file handle */
 
-/* Flags for execveat2(2). */
+/* Flags for execveat(2). */
 #define AT_EXECVE_CHECK		0x10000	/* Only perform a check if execution
 					   would be allowed. */
 
-- 
2.43.0

