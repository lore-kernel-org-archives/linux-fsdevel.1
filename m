Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743633;
	b=e0EBUbKccMHiGMJHOcbjZM5BYLTXzFHm8bqQ5C7PpeEqWiUasraIgsZvpcjSUP2ExceI
	 pUUmu54MjjiD/ZTSbcAG/KVS8ModektImGSkAsoVkJDGAxMTy1Blfgi+C57KJp73+OZLv
	 kyFpxS38vOTKAEUOJSTEhOygiwNJvlBMXVGr6jgmsONXai1MCxLks6PziXSQB6Cz9J3zH
	 wrJbiCrn6aO11b1PagZoy7qdAnfBx4f3tRN1cxVomW2AkooOfUyE5JfYGDGKQefsefj1b
	 5QbgBuj6n8g66WsYX38gOEpkLJVcdEcdJBMb3COGSFDttTfrDsQLdF8FJpsUvjbKzHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
	b=E7BYGZA9VdeNCf8btRyhgC7AjIT17sBBWrpRq2ehIgBw2bK0BO3u5dB1NBVZNYr+Z/Gc
	 hZNpAK8Y1M4Z2Kab/G7zknwoaaU54Jv7C0tEfD6cNxJc45bIjbodfFUYjALEkTwo6bjw3
	 dbhZdJy51/2hlHfzs/NXSFY5qrQhJyQbYrkD5r1U4Ela/F/UCSXnveo2Y7swrhN/O50Sb
	 pROoHzEhow4w46SA7HmJldT03GtgpeWd7pQaGSqNi4UbQtmrlpqhGBPffu9xvm2gKa6Yf
	 3ZgmW/fIKUKqY1jN1+TqNxvZLxSlVpd47WfHYoixLQ2loXGhOR8+492+IwCEnbUcm5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWQarWHI;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E07606A686
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 19:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E07606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWQarWHI
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86882c3d721so1775172a34.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 11:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743632; x=1799348432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
        b=ZWQarWHI8+nSxTUVFwj6NpPxcWbDPdS6XyOyFCCjJRNadtqcUnDfY7qcWhGhhxC8z4
         EJn4MHKVTl9EP08CUkeL1iDeophrmE3gUr8vtCAtIcvxW1PGgOR9+VeeuwchNdxOIR+6
         20XHnOEho/wpKEEW8xqKpc2QtO188oBHyh8TFtTurUJaNETkDiFny8ejswbytO+LKqq6
         0fKPr+KM7GYA22Qd5bqsKtWp0++8gPZWLkzQJ6dETImKjj/bRMi44Qf2RYPIroggU6sI
         QsspjIIGDS8j1NoKfTrGim//5lwqxwOBccpp0bKxQX1kXuQIRMsUPnxXXmBDeY26QiRS
         hJ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743632; x=1799348432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
        b=Ay1ZgstEBConsZP9aS7Juacc8dgmu5TNx5ZtOXP+G75wbhy++O2yzdEtk19968MUlX
         kILNfTa54ibPAlyjVKHjw0b63WdGg0ePtKHo8oe4NtvdHyE4QlPD9arAVjd4gYSop7q2
         ZM9KfQpnuL9Qi1OStd6WQRGPFiGqsK9dCAI9Nf6rtmkd7PpF0na9GFegyCOk18pyWa1e
         oJKfQD/RWtMpRIjA0fB5kxB69burjVH16tDZ1gjDeM7+Sdfj+zjOq1HXix0uyB+HwaNW
         N20PnPd3iYMsj8XFkqrq4OD4k1TH6of5XYPwNN6MN9kLKT60ToYSFGR0ss7EjjbG7uMc
         HMmw==
X-Forwarded-Encrypted: i=1; AL+hErGBcmGYtqCE2G5LENXb1FNuTKf4gOnrBNFyNTPe7kVwhxWcK6TN/kQ9FLgH1T+388YlvV6eC8Q056NKPIqP@vger.kernel.org
X-Gm-Message-State: AB4q+uH9WFAdN5zeuc8z3mzpV7owfX1W0v/LooB3ot3vcjIGom4gMnNR
	jEPaBE9cYDpA4STYOnc4YojfGjK0xKzGwfipYCPTTEv0pzRExzU4nf6y
X-Gm-Gg: AZFdTZcAGaJP31buCoosTc9iKxmoCqOdbkoWPMrZTFr2gwgp+qD98Ez4lAzHRSN2nL7
	xiEGGXL6q3qCBhwigIoFD/X7/CoeMHSDx+zWYomKxYg1ovYrPfx3KZwlVTR9ukRbotu6TDh7qDj
	3FASJgmb7UYd6u3ipZ+ojcfCp6FUGKJZcA7uNora4J8MneTdV23fXemCf1Wc/LZEclgLjLAIZ04
	iC9q+zZ1Z6a5ytVp6aXceTSbQtLQP0BBFGgSAKlCs6HlgKz4R4gUTDL1xsfsR3z92fR6vG+/EYh
	IKM83wWa7CkgRaQvA+H2tO3TlTIjJiUMuExwQoLZw5bMtsObzvPIWgQYG3pUcOqI/9sqPHIXoTB
	ZeMl1jhWQbap/xxRZyFZQvjN+sEJWLVNFD2foI4PW0A8kEGaGcxkTvkhQ7y7Y9u5sErNstU7wwM
	SkWqjtPnCaMiO+3V09NK5236bBXV0JhbLDJF9ji1mNYYZ6sKNyDwuTMmMDg9JekRcfYKk/wjzc4
	k1oBt9MCoi8lZReoL7XBTmW8F7TCFw58PYofK2zBpOCuBj/rULEBE0GyBgTqoVRZpuFUy7brwhe
	IlSJFq+2UhAUOZgM+EjWmS7gTrURtD2n6hKrL2A4+EsXYHSYS4q08amwRw+OvPleM4IeTa81HQ5
	NmZrqw2t4oK/S7CnWfw==
X-Received: by 2002:a05:6820:200a:b0:735:90de:a0fb with SMTP id 006d021491bc7-73abcd62dc6mr21297318eaf.3.1798743631846;
        Thu, 31 Dec 2026 11:00:31 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm29624629eaf.5.2026.12.31.11.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:00:30 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <serge@hallyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v3 1/2] Revert "userns: security: Inform LSMs of capability check during userns creation"
Date: Thu, 31 Dec 2026 13:00:22 -0600
Message-ID: <20261231190023.147890-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231190023.147890-1-danishkhateeb03@gmail.com>
References: <20261231190023.147890-1-danishkhateeb03@gmail.com>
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

This reverts commit 8db7265b44a2fcf613aaf0666573b256bb94520b.

The next patch removes the only check that passes CAP_OPT_USERNS_CREATE,
and no LSM looks at it.

Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    An LLM was used to help with this patch.

 include/linux/security.h | 2 --
 kernel/user_namespace.c  | 3 +--
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/include/linux/security.h b/include/linux/security.h
index 16483d552be6..1b58f53cce16 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -75,8 +75,6 @@ struct nsset;
 #define CAP_OPT_NOAUDIT BIT(1)
 /* If capable is being called by a setid function */
 #define CAP_OPT_INSETID BIT(2)
-/* Is capable being called from the user namespace creation path? */
-#define CAP_OPT_USERNS_CREATE BIT(3)
 
 /* LSM Agnostic defines for security_sb_set_mnt_opts() flags */
 #define SECURITY_LSM_NATIVE_LABELS	1
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index 2a5ae7f338f9..46e0ea2bcad0 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -134,8 +134,7 @@ int create_user_ns(struct cred *new)
 	 * audit: the creator may never map uid 0.
 	 */
 	ns->parent_could_setfcap =
-		!security_capable(new, parent_ns, CAP_SETFCAP,
-				  CAP_OPT_NOAUDIT | CAP_OPT_USERNS_CREATE);
+		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
 
 	ret = ns_common_init(ns);
 	if (ret)
-- 
2.56.1

