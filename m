Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892135;
	b=RXhJ53c4nr04gCrmjY02xD415oS2eazeMJzfF2cxrZeHY4AkKKlAQSatIiRq8RtP2MbF
	 RFPtDSjV4bfOPb9XFpdJylkW7B++f38e9Hry5y8VZcO2tpXudzvxKP7wl99cW6ghrsOcI
	 CGrkyc1A4ewIj082+hKCmmC8tTrjmh3I6Mt23GwSnwDQOWVr1RuEHn5yOhFyRwG5LoH1+
	 zs6dYRfJmEuBK1eoixRnkazeZ54cmT3Z4bFXGdkTLeoc2b8LLy4PGqHvTG0qQCmvmFoM8
	 Ihc947X1/FXJ4uA+t49Lmm7IgUDLxPKw1yPzrZIMiuH+ASWps5DclzssGno2UIQqbag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892135;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6Nn9i7cgDlwXijuif/7p9wo4WyfpDrRedtKEOB9/Rr4=;
	b=r/15Md5i5xn3F5q5MbT8dp60GVofEB2x+1Pwi6riffm1c/kDGtfqTLG2OaFi89eP66rV
	 MFKY6W+M1AMTJ3QHCQu8vrfXuksH25jJPAhQxjMHedjE0JFQWi2fjfuv0DauUgEYCqZTj
	 23mwE0Z/KJaoOMQuZJvkCg0/8f7GPhuMAtK923MmoY4oZIhW9g/mIPMiqooBq1bA73Q8s
	 Apdgk+KW7ffEA+sAUspSKbN3geHrOc1Rk+8YsPWlhk3t130QhdAzXG4VZLBrWkU6Kh1Iy
	 idVagx8pvG2IqcSCITfubGVMv6fDeQ6A2exxQ+Duw0AcJ+Ja25lr6aEjyPwk2qZ2W9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5NIf10t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A05606A33A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5NIf10t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0F2C1F000D9;
	Mon, 21 Dec 2026 22:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892135;
	bh=6Nn9i7cgDlwXijuif/7p9wo4WyfpDrRedtKEOB9/Rr4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=b5NIf10tb0Io7koAALrdtqJpgYJPoF6+usL2/ayLmzNe1iF4ro1GKmimvBYT/BYtz
	 qjis9edu+YwmCVNNrwQVxPqbZTnOMYJDm4kXlxhnrvS/MZ2cUC9m4EEG93orD/pyWa
	 mtoQGHyYRfe/5MFBVEXs1Z2MoWW/P+5W3HR/VvEQU8btOGLeESBETZppr6yPacjJWo
	 hWdhOBckwKtod4qMRsmBDMLj48EBwHBrrWWdzD6cgmfbHemfvN3VAi9WeBpIOuRlKI
	 YSqS95EUK7u1cJSMcx4RSkcWic1XMvRrPHcEVww9Bfq6PCiskqbfOS72JuX2/Da5Xq
	 GqTKmdMJQBX1A==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:20 +0100
Subject: [PATCH RFC 01/30] vboxsf: set the timestamp of the root dentry
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-work-dentry-atomic-v1-1-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1188; i=brauner@kernel.org;
 h=from:subject:message-id; bh=iMPeZ6DAnDejmmha4oibOw+gpiA+EcxzvTDnjtSSxEA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKafpB4NLlhBHoDxHoJbqUeakKa1PRbqfRxZag
 vWSNYB9FIWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymn6QAKCRCOsFbVPuyx
 LSG6EACO8yzF2REuqEiaML/R/ipqfJ617K5YgpOxotL++yJ+JOkiSa2MZkC86pTDIvx9/toSIv2
 +6+JTj2X3Y/wS2WarJPPhp43mg3EjM6DbUd4D80xAZ2PgMAx6j5Icg7HdKM3KFOxlmqRfPK78pl
 lWimB6FukZCObPbQ1NSwpse4yVmDRB03XrzMhAl91BmcG9Loi8EbQIiGWTzEEzgHUMu3thnqKuj
 HCjUXDojmcZIDuEFTbc4nW0QyDOt2mjpYol8wyXjDy8jHglnUiHkrSDk8pI8KhzxZS6XsKQOmlN
 r79msgT+ERKvtG905oXnRhvIG+D9M/9PJozeHnYjacJ0FFGaUQW/CvZu8boJEVbyQc4q0Pu+r4z
 IzDK2gP3h575MWYVcb+6qO7n8jtC5+H2cWH7oMzTIBY0KFdMACg8hFGDnccRsFt+fGfRwPI1LMC
 NyUi0vuSjmPDB4G77dB9t0bUsuQHkA8yimDHTwaofrQia4xFhTMginMTy3r2jMCvFFHKSUWPaVr
 NH2zlbzTjtJ3HGeJLFiwvmkUpiL/KL5Vj4GYZoLFCZS5gg6bhVRUVha+wqR1AghzJxhbeglDV+M
 vRhs3ei3NaGHboPyr8wdFJ2+RkGAastid400CD5SC0InXDr13kPoKm9u3DjVQzDu49aO1x6R0nd
 Ep54x5yoy70Ju+Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

vboxsf remembers in d_time when it last retrieved the attributes of the
inode behind a dentry from the host and only retrieves them again once
the ttl has passed. The timestamp is set when a dentry is looked up and
whenever its attributes are retrieved again. The root dentry is never
looked up. So the first stat() of the root dentry reads a d_time that
was never set. Depending on what happens to be in there the attributes
may not be retrieved again for a long time.

The attributes of the root dentry are retrieved when the filesystem is
mounted. So set its timestamp right there.

Fixes: 0fd169576648 ("fs: Add VirtualBox guest shared folder (vboxsf) support")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/vboxsf/super.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/vboxsf/super.c b/fs/vboxsf/super.c
index 190b76f04d4f..2c417cacecaa 100644
--- a/fs/vboxsf/super.c
+++ b/fs/vboxsf/super.c
@@ -212,6 +212,7 @@ static int vboxsf_fill_super(struct super_block *sb, struct fs_context *fc)
 		err = -ENOMEM;
 		goto fail_unmap;
 	}
+	droot->d_time = jiffies;
 
 	sb->s_root = droot;
 	sb->s_fs_info = sbi;

-- 
2.53.0

