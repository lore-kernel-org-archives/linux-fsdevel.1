Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676104;
	b=k6dcS0Bcs2WtTz9/2/r1SbGPPyT3OikrsPU34zpRvZ/9JyM4wyYrVjM/ldQzprZfmJ+N
	 bTQcrB961TBLXC7Az+LtnYPxp8y4w/5anPlh96iHhk0lCBpGiGm6GSfLqnDorbTc8ywsA
	 buA93wpivFAGti4djOH/c3+f1FtY5urVYNSYsPMdyhKtj/uRVyjW9c+pQCHakUi0PIcjY
	 0UIkbw15MmBXGEwWoSn0geCkySxRgsVgwW9EaSqV9Nxve16yEnG9V1kS+Q6QSHuVRIMbj
	 I5QeICg2bc2HG2Z3QxZKQ5a6HO82f7mO5qZ8D0bdjg9uwr1aRSYT9rrAHvNwGVirM2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7SXluePzdLC8FZQjNxMg4zX8NNnJvx2kTB40uYbCaYA=;
	b=3TiTwTP/09SQf7IpLmSxp/Ov1Y3jHR5TOxDKKqrxa/b3rZmVEhkH0q8oxM+XZTIy9TVv
	 sKDiM8RI5nPzPeWsWUoINvaa+H+gAWFEArtTrDlM7YuG+2aMMUhuLrLgwG1UEC0/DTPBQ
	 Cr/gf/HFe/L0YLgpxbaI2QpyOE01UJKGltlwo9OVFgH4iHFchetLa56T11PQ+J7o5J6PS
	 /yIq4NOPv8hKO5QdROMpYobteL9TegoWPSMpvILg4kivhULZVH9zEYAcnWixSHDscRdQx
	 tsLXccBkJv76MasKBNCgMfCGkdt7aM94Lw1Sk2ZkV0WMb+lkumJHxrjTAOhgf2Sr4Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gONCRVTt;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5615D606A331
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 10:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5615D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gONCRVTt
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f59ea0afa4so420285ad.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 02:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676103; x=1798280903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7SXluePzdLC8FZQjNxMg4zX8NNnJvx2kTB40uYbCaYA=;
        b=gONCRVTt3kpYxuqHhfLEDbPyVM/l8wgTeLnhbkuhy4pUaYF6DcDZnp5pCame+oJqDn
         wFotLhIAqvhghsMQfc1yfXBk+xFr8NwutYMZ7eGqRjrexdQYi3Ojzxb/ReO1eVfn/GWv
         514D3JS1rZ+LrAfRMcnoycYbya8oBlwfI2i3xxy6Jx1srbnNCB1IoKvhAY29lZse8Iu1
         Pi0+RQKTmHUmBsMuzP9x/nBgFH1dTze4EggIJBnfAZQao0hQLnz4ltsT8NyPQbmYs6WL
         sO1lvPHck08ptfIKDWy0oG+TCFam0J+0UJh1D6hyWNvyYx14c8jq49AIIh8bsDHG547m
         QX0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676103; x=1798280903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7SXluePzdLC8FZQjNxMg4zX8NNnJvx2kTB40uYbCaYA=;
        b=tEGz3XXexqXUjLdSy8BWJ8HPDlldmYcuLz+7FUJ+gMCnHhrKP0iD5d/XLqt9is1izR
         xil/Igl6t2Irv3w3l1q6y7E/C7nABs20zTpPJeHq5+piIw/xH/3sG5u0tBkxjfO2goJ9
         s9K6ZBF/ye55wbuNKNw4SCFW0OqPxCquZG/Bd8nkOJ3Qh9FM+UQnUdYjVTEpMiwRLNSg
         TkHP2TZhQpt1L5WJVsUCp89KpJwoj7pyUCn/83PstGuctgwnVD1I80FczCu5iKAcWBof
         3hat4rRC5LccIZvLDxFuwGvySeVkzIdJye/GXPBbcEqyBWCmrxr0YqxPuY11LiOb+Ns3
         rG1A==
X-Forwarded-Encrypted: i=1; AL+hErGp51pglMMp4xIPZFHvgN1WhJrAjfIvEILZjEaOLX00TqirRYkYJx6aOMoXcYgxVDne7Q0R98HwVy6D4sbH@vger.kernel.org
X-Gm-Message-State: AB4q+uFBNzp/7On/ulTogKNwQRUUumxiDBPMRerewxO4Wt57HhKfZeZ7
	lGoUTM0mMwqU3ijo9ixRncS5GibIGJXgGnGVsttRVjm4W4srrLylsvHi
X-Gm-Gg: AZFdTZdCrliaw3/RMLAjus+7Hy+n//ndE0kWXoyr0D8pjB1r5B465pPLtQHqQmeGZkT
	suaEzcdRnnCHoznPFtqNC4MJp1BuRgGy6ZBPSFs1hiKfkfLQDRR+csL4ynXdrd9TxHbIM6t91g5
	hVnaVgcNYiR1vzFnz93tXvo9KEH5tfhr4Wd6vbsj9ZTBwxuimoQ21PhaWFJMxeM+jC0rouPgPjB
	EwYpBkchGjIhH7/NhSD1n75bMIFbWJpTVr9GmGE9qMeRn3e8ac2Ma3kNqlWfhfTIJJoFYOd6d7Q
	La113BG9hnROEu5zMUlKk7W93BgDPdXTVARIHtRqcAGDaoJnJhMxkA05+2y0x0BuveLgzN45ttq
	icz6TzNGnOYoiFd9TqgClGD+xCX1htULNIcIAwxyysINr/+DYu/JZpSpVTBsh+P9hIh1JNaTTmH
	hO63FxzGgBNbOUKlrj7oTmZ06WtIxdwA7kI0mSHw3x4YZudOqoy9m1INLiZYH3c7uQLnsFLvq9U
	w6x/Ol9pdGXCSqSTslbYSQ6SwjmczjE181dBp0WYUsxrKiGpaRV11am5A6NAf9197vR4CspSHO3
	iwq7+/tcuQ3R+fvbREWyALj3DwvjametefFyZakcSB8k8sbqxqnHnnUtX3w=
X-Received: by 2002:a17:903:90b:b0:2f5:5142:bb5a with SMTP id d9443c01a7336-2f59103e507mr9204655ad.52.1797676102766;
        Sat, 19 Dec 2026 02:28:22 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7f6sm8969815ad.32.2026.12.19.02.28.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:28:22 -0800 (PST)
From: Haocheng Yu <l1za0.sec@gmail.com>
To: viro@zeniv.linux.org.uk
Cc: brauner@kernel.org,
	jack@suse.cz,
	rostedt@goodmis.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>
Subject: [PATCH v2] fs: defer filesystem inode freeing after initialization failure
Date: Sat, 19 Dec 2026 18:28:09 +0800
Message-Id: <20261219102809.1340911-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261219061005.GC989762@ZenIV>
References: <20261219044318.3905191-1-l1za0.sec@gmail.com> <20261219061005.GC989762@ZenIV>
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

A filesystem alloc_inode callback can publish its inode on an RCU
protected list before inode_init_always() succeeds. For example, tracefs
adds the inode to tracefs_inodes, which remount traverses under RCU.

If inode_init_always() fails, alloc_inode() calls the filesystem's
destroy_inode callback to unlink the inode, but then invokes i_callback()
synchronously. The free_inode callback can therefore free the object
while an RCU reader still holds it.

Use call_rcu() unconditionally at the tail of this failure path, just as
destroy_inode() does. This also defers generic inode freeing, avoiding a
special case on an already slow error path. Filesystems that handle
freeing in destroy_inode without a free_inode callback still return early.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing freeing")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
v2:
- Use call_rcu() without testing ops->free_inode, as suggested by Al Viro.
  Keep the failure cleanup consistent with the tail of destroy_inode().

 fs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/inode.c b/fs/inode.c
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -349,7 +349,7 @@
 				return NULL;
 		}
 		inode->free_inode = ops->free_inode;
-		i_callback(&inode->i_rcu);
+		call_rcu(&inode->i_rcu, i_callback);
 		return NULL;
 	}
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
