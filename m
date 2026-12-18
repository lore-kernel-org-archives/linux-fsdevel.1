Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590647;
	b=qAn2Ca3cpLgH75varpOSYF1D96zyqi/wnd0KbIcRCRgJRQaf7uqhJ1VcUZhR15FXvNSv
	 1a0bHymrkiUkPsT7qzNOJOmVvIoecG0jhMUtjE8zmaYB4GCU9ihARcDdt9Crh1ZRvcnw7
	 TbT0Pe0tO8bsPgPPlp846NsDtqh+mTqH5juSZ7zjvfEOYOfmNM6dzk4BxK8U7rLOMcccA
	 YTl7h0XwHFB9tVfvSJWT5UBsnOmJay9i0DdY6nuClAdeeRuxcVWevJFw/2n2hrYfWxzX6
	 qONS5F5Ly5nPcJZQL0OajphM9yg3l2gbCVd6+vOfTpZv6M6Wk/cm8f6YzOg7HpwTghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
	b=KlLficZzLmCgTpHAIgIxy7O2fk37GrcymhtI3UnUh/gKwAMAIcmkQ0YjsziJ0GmjMacI
	 eFY7xBik8NUhA54PoADBT3kVosz7C8RprngcahaCcvr4SB0foMeP0oiT9ApeGnZoD8MAH
	 J4LXKKRlcalZsk+Y1yKw515dZbQEZWOxbamUQKX24ZTj/8tUCh1ToUXyj3Ef+ZQwhqux0
	 QtQP1NcGInrip+AeUXGU6/LeZVco9USVx3Wycb7hW+8a/tUdtBLS2Rypfh3JNbKtWc8RW
	 ZQFZrmDVeMVF2JWvkgUiYfwi6cGo5vn2/DvEGTk2O5mY8GXsDlDLcgt8AXN4ypqF/XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOmfq2OG;
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1836A606A693
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1836A606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOmfq2OG
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1b5ed0cb6c7so737143c88.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590646; x=1798195446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
        b=kOmfq2OGOCAdHWEBjDeVk034lQqKL/WZqrLhhAsGP9gZ/tQTmh6VbCejxkErNJgiph
         WaYZiv20XQspBDWJGXIVXLLlGOzlT6qjnrTJ/LvjZxxPyzpMwoEbzTzwHWHQVKam7j3e
         p9pC87FaRGTZ6EMHJPQKGCKSiW5EgdwEPdU58/+JD1quxR64r+h4wMN/rOVFNVSh0oyz
         iRxIf7FGZtPJL3RAo3/xZ0dcKf4nTiwdQcTR6YLA/EmOTZzFSfWV7v5KdaWBxFvro3zk
         X4fBU/YPfogvW8mOqFm+ZHYVS6s5XiGDSgf89Wj8Q9GbjjT43A1kNGi/5yGlpHL5YkyK
         5XvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590646; x=1798195446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
        b=h1abniTlbNFpXamZHIRgERqVF6BQ2FJz32XAebbZKTTIJLiidgf4qqJBDCvkgI+e6m
         TcmXbgkAuuCpERuAFlEDEP9TpvHFvD4/GBmYbrCFPfPYWNhCcgrG7hu8phFbXFq2X8Bj
         kym33QIhj4vc+6JP2Q3cYI+Ie0wThlCQX4WEkwrh2bAcRi1MiOvbaxTLcWEE+MCPVdT/
         ZjiTaIOzJb5K4BsmtiZzTrJvUi4tsNCdY0/VGEX/E77sGuDOH3YT1sXN5XZ6D7XLsAkD
         zb/s+H1hkezPaxBjW3O9dqEgWaFYkYTVRLtwIdtx2wFpwOqaSYyFtxBr2An1hO6SxTWF
         5aww==
X-Forwarded-Encrypted: i=1; AL+hErGFUNYKYSgzQQKxw2ZwS7CurwTFAffPWx/b4E7AYmtlg8PfB5E59iqguhm9jDsckINKxIjt0iUEeUbxkHgr@vger.kernel.org
X-Gm-Message-State: AB4q+uEMdMuogBij81QiDb+NdBbvG0nkgEfojv8E/+JUunmhAtq/n5hZ
	ebwlz4wRUmPMKts7LOX9IOeOpivPtJWIs/dJvJRQY/8yDHEBqZtsIunO
X-Gm-Gg: AZFdTZfBgej7IalAkTOyObHI93zt9QEt5HydrQfxRM6vbq2YfkPgXPdF6AxRQzVVdj8
	6RVfFeusbmCyHwEa4ipQkDkh3WOpHhJmb15qYM+Ej91b0jyM/a+2Hn5+CuOwEND7czwCtgK4ykj
	RS219BsbjcNutt69Avp8a6CGDf2fPfHFYYc7JBWR7H6th4+UgktGI5pbdNq990bUBqzcVX5UeJV
	hkTZ5ZCiZn/8Zc5rbKcPvCdx5ypR75gSXl8IDEJGLogHIjb68vUvhehUPAMZBMIFz0gsBcayUFR
	1GScpxYsjarjcsCU8TWUnLlgHZp/bGznSiN83FOi+oXc/giLUbmRYJ+wfkMQ4OzLlKBxhTG53tM
	n9VcfP28JBBYLIFC0Xv1wJpzETlOVgleZuP4oU+552Yy0HkjpAhHV/Fq6PtHE8Incva4JHcVNVY
	mcESeozjb9Blxp5xnj2t5ogYu3SooJVL6uN1WM9Y9yjqf48TMUSaOGSwCjwyXP4mNXG3rju9Hor
	i3OYC7vlpPIsKzwO+viLh4bx3DspD7LI+K4cj6V8akMQa1qX456Ed/c9nCHDQVMJgJyXmPMhRJI
	s2Rr6HOAyeHzQGLba/y4eVsaQEUOfugFJOivEBsWrKsk+HX9BqQ3F1eSNKAfwVr7368EAXvZ0S1
	a2aBEbaQZ0bYtHS01+zUxjqHJ9AJtg5DbVKU03G7n8zERmOvbE1v7Me36miVj
X-Received: by 2002:a05:7300:7b91:b0:386:b4a1:d92a with SMTP id 5a478bee46e88-38a721ec95dmr6798544eec.1.1797590646140;
        Fri, 18 Dec 2026 02:44:06 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:05 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v7 02/10] filelock: age delegation bloom filters by elapsed time
Date: Fri, 18 Dec 2026 10:43:47 +0000
Message-ID: <20261218104355.47010-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

The filters inherited from nfsd are swapped only once on the next
lookup after a quiet period, and swap_time is reset to the current
time. If more than two 30-second periods have passed, entries can
remain set longer than intended.

Age the filters on both lookup and insertion. Swap the filters after
more than 30 seconds; after more than 60 seconds, clear both. Advance
swap_time by one period when swapping, so a delayed lookup does not
restart the interval.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index af00c9f6ccc9..502d2ce2b35a 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1515,6 +1515,24 @@ static struct bloom_pair {
 	DECLARE_BITMAP(set[2], 256);
 } blocked_delegations;
 
+static void age_blocked_delegations(struct bloom_pair *bd)
+{
+	time64_t age = ktime_get_seconds() - bd->swap_time;
+
+	if (age > 60) {
+		bd->entries = 0;
+		bd->old_entries = 0;
+		memset(bd->set, 0, sizeof(bd->set));
+	} else if (age > 30) {
+		bd->entries -= bd->old_entries;
+		bd->old_entries = bd->entries;
+		bd->new = 1 - bd->new;
+		memset(bd->set[bd->new], 0,
+		       sizeof(bd->set[0]));
+		bd->swap_time += 30;
+	}
+}
+
 /**
  * delegation_hash - return the key of an inode in the delegation filters
  * @inode: inode to get the key of
@@ -1564,14 +1582,7 @@ bool delegation_blocked(u32 hash)
 		return false;
 	if (ktime_get_seconds() - bd->swap_time > 30) {
 		spin_lock(&blocked_delegations_lock);
-		if (ktime_get_seconds() - bd->swap_time > 30) {
-			bd->entries -= bd->old_entries;
-			bd->old_entries = bd->entries;
-			bd->new = 1-bd->new;
-			memset(bd->set[bd->new], 0,
-			       sizeof(bd->set[0]));
-			bd->swap_time = ktime_get_seconds();
-		}
+		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
 	if (test_bit(hash&255, bd->set[0]) &&
@@ -1600,6 +1611,7 @@ void block_delegations(u32 hash)
 	struct bloom_pair *bd = &blocked_delegations;
 
 	spin_lock(&blocked_delegations_lock);
+	age_blocked_delegations(bd);
 	__set_bit(hash&255, bd->set[bd->new]);
 	__set_bit((hash>>8)&255, bd->set[bd->new]);
 	__set_bit((hash>>16)&255, bd->set[bd->new]);
-- 
2.43.0

