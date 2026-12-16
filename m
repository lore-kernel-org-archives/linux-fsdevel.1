Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418342;
	b=JFf8Rng+slO0iUVSrh0IINskxx2PvS1BDyNi6u7aoDhTzwNecxjt+97WZuoE4UuVFskw
	 XAzV2dd+eoa02OblWNSNZHceeBcj1dmJXICRDP2jwInsx8+pKcxOUnNRJT0ggex5axvLI
	 sqN+aTdHw7Eeiz4k9pASMbG/IiKhW+DOfgMbs/IfA7L0WEhwVSNMrAJQpgURdQYeIQynj
	 RJC4Aq+3MfPQcxt233vx1yJT78/ui5SIcz7M2+Gghig409iSkhmxOqjz7QrrarlHv3VDI
	 co5YA5fl/3OlZh6cs2ikjj09nQz6irxaV3Na+7WOTgNHamW30Mms+HqUbu7mY1C+KDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
	b=mCcfAMsezZCqldfg40XaPNCP8fLwEnQ5Z6pOELFeKT/xV+cuKeiaw0ebLoSyDO84/KwX
	 L8HvoevA3yq0uQlAnAhSuI6EELSgqJMpJW6EJGl1dE0ARqqIdCiV5CrVa8c1M6tO+qaiJ
	 e+h/wSedyXhLX/yfbDdGNQEUR3F3nfml207Frwu3y5luk6qGttUBingyWKaA/7yGbyo7T
	 +gyQSb0gqNL03nRuwpHnocQs3vuQRgEdHb5W/PfDmr2oH/+jmpu6t4GM9mmtMFiwg13wh
	 tYh38r8+V5RA9d/g867YCcgks1vZqxHUsG4uEZodwtpubZkZhv+GO43zxnxuegZbafA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="E86I/LGy";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A2460A2615
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 10:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A2460A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E86I/LGy
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1282196a91.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 02:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418341; x=1798023141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
        b=E86I/LGyK+qVb1KNdPOWajaSYXUaswccw6Trq//H0Ih5SNxZRIxEcAavt8r/nBzA3f
         BXL4Nk0RXxo7WJabzSyrY+T/Glf8EVzhXRc3UwRCM/0Lh1aAw0F2Kl8BSmlLtEr66xvh
         Gm8T8BtcFlQiRmVQN5n+N49chku/gTcEQ341S0D7VQBTypgAt6t6i3FoE/+WrvsTD31y
         b1LWPkZG16asnUj9DaA2hMGfDB7Uh+iWN6yxd6W31p7eR6b6cSbd36TaAmS2ZU2pVBeN
         MIJH1zNtbMTlsS5/zqKMzfke2hS+S3kzzftjs/kk7eSzHd9waWFtQkMx8RsWutTqWFJU
         K6Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418341; x=1798023141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
        b=fTz7pzeDsbrU5gNMLX/jXObB0hMUE8bNXryBgknMD3iF29NKT+9nEjDNaPFE21r/5i
         0bNkUcGou2DUw0ee7TlPbgLY1FAR+E/XBrX7wH56U3rzqGUro+85lwcXQ5iyBFJsMRwq
         +7sqvXlgDQydZwkqaDf4ersOg3hYrjgpMv7V924JeEcf+e7Meq9B9VfT9nU/vsjrF0hx
         podnh/zHTDENgWKe265663JIL1qAD4WOBss+yXdpzum62aoMIajBlwrflybr308q292u
         9VVmlZVxV0PEZsDSzUaovmw/wR+XG9L3iH5d6ktERIieuLwcDhCPojmdtkZa71qZzTwB
         B3hw==
X-Forwarded-Encrypted: i=1; AL+hErFQQZyXb94rQl4z3mZoidCp+CoszrEv/rEpPM52kupj+E3O/yKtcRGMTyMbqokfdlETEvNMuy6WyiDnDGjm@vger.kernel.org
X-Gm-Message-State: AB4q+uEmLzXYjEdNB2U74u3KWrfRyvJ0SUv5KPlC7mxIy/VFot9t3OBA
	DtqDh4PFK8HFn8A06pZvsuWmOib/2d64qVp90UhqEwRU+9mg/vzGHBHEQmXC6MlfSRY=
X-Gm-Gg: AZFdTZfvbOkxvZot12C4JGcBVbY02s+YaUvaEGqlDCdrzworixUxalK+gvzgfJYu8DU
	rJ8YhALLmkAzuTSSGusnuhx7q6YAeijTXbOw/4NFsKdaFxLA7g0vj7foVDEcrTulzYS4WY+Y/xo
	pAeDc06jSeYv+E9wal/xrAOkV0NgqPX2kiiFZYtzNi+58ZGBU1A1uMqTCRJ8BOyaOsntlc4hfWI
	AYg8DH3Ys1Idk4OWZvwLsV58zQkoWasH+zRpzVzHaNmCGhVSYcCHMzCOHXepnmKHvBq5EAWL2xd
	PWa65/p+hP/ZxpZyrCKRNRzqByjSi5YQADj3zstx4LM3g2EBFchi0gpbMEoLHiy87K07lAowYX1
	3pmXs/I8u4Tvp5oIuxpnyKL7uEGZRQd/nC9mFISQXjpZAtK2Ggw3VTA5/E0T2PEXgsurQesuOdG
	ArZchRhgFG0snfwzkBsdbf5PmgzFFt5dmoUlJkYVX+1VZkb9f5CCAHaa+8e1DnwSNeipXqv1kVc
	dPpDGkK42JAZ1UUdmylM1Yq7ouZ7MzTic5DiSV58bPKeYwJgf2x5eIZRiOper3kIPTc70peiVh5
	P8BjKtQ00oKbXHHkA+cMumeQCNy2tNNrG2lZUBi8I8K5A8XpfvKOc1tt1AFS8pQvmKFvgtHNcAb
	AvRlYJei4EtsY/KE=
X-Received: by 2002:a17:90b:4c81:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b94c7732admr1533255a91.3.1797418341559;
        Wed, 16 Dec 2026 02:52:21 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:21 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/5] samples/vfs: show the project ID in test-statx
Date: Wed, 16 Dec 2026 03:47:37 -0700
Message-ID: <20261216105146.1375614-6-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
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

Request STATX_PROJID and print the project ID when the filesystem
returns it.  Show STATX_ATTR_PROJINHERIT as 'P' in the attributes,
the same letter that lsattr uses for this flag.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 samples/vfs/test-statx.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/samples/vfs/test-statx.c b/samples/vfs/test-statx.c
index 424a6fa157..148ce814cb 100644
--- a/samples/vfs/test-statx.c
+++ b/samples/vfs/test-statx.c
@@ -143,6 +143,8 @@ static void dump_statx(struct statx *stx)
 		printf("Uid: %5d   ", stx->stx_uid);
 	if (stx->stx_mask & STATX_GID)
 		printf("Gid: %5d\n", stx->stx_gid);
+	if (stx->stx_mask & STATX_PROJID)
+		printf("Project: %u\n", stx->stx_projid);
 
 	if (stx->stx_mask & STATX_ATIME)
 		print_time("Access: ", &stx->stx_atime);
@@ -163,7 +165,7 @@ static void dump_statx(struct statx *stx)
 			"????????"	/* 55-48 */
 			"????????"	/* 47-40 */
 			"????????"	/* 39-32 */
-			"????????"	/* 31-24	0x00000000-ff000000 */
+			"??P?????"	/* 31-24	0x00000000-ff000000 */
 			"????????"	/* 23-16	0x00000000-00ff0000 */
 			"???me???"	/* 15- 8	0x00000000-0000ff00 */
 			"?dai?c??"	/*  7- 0	0x00000000-000000ff */
@@ -224,7 +226,7 @@ int main(int argc, char **argv)
 	struct statx stx;
 	int ret, raw = 0, atflag = AT_SYMLINK_NOFOLLOW;
 
-	unsigned int mask = STATX_BASIC_STATS | STATX_BTIME;
+	unsigned int mask = STATX_BASIC_STATS | STATX_BTIME | STATX_PROJID;
 
 	for (argv++; *argv; argv++) {
 		if (strcmp(*argv, "-F") == 0) {
-- 
2.43.0

