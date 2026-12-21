Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892213;
	b=TseMqagkUPq+loZGB/b38PMW+J4vl+1oOhqVTBCaC5rcMseMmHRT4mDU9rYz+Fi1+g3b
	 coYxTWOAM1gV7KZh88jAczxXo2Ajxxz5zZaSfv27RFILkJf3K+/9EAaE8hLPf3UXRplam
	 P0HDt2Cnxsi4PnvlDuwIWocXPWT6en8Re4aj/cOE94Tbq3AZ0P1gg+/O/cIedGDM+DliK
	 bXuE/MpCIhA8woblMI/2j9oFDyB84kZccAvbC2jeCSL8Ppa2uu9wnKhHbsRCWMfoLVonO
	 /2aaoBUcR0+t0+oVddVpwvsfOPvSYp0EHsW+TyZUu55007zT+lv+wpTRuf7IeelOxrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892213;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=U5bFAVGFylUFWk95xoLcZw7iiEY8CLCy1Z6X2kF/FWw=;
	b=x3q/NI/oKI1dvk7mg2FvuMmK8gsUw49pG2RSiZlPC+7UrK2kk2+VDVPJn3HMSxbrWPOC
	 1gDfWPY5UrEYa0yzM/rcSgb0f+CQszZuwORmwGw3kasTlOC3XZHOfZ1BMq3ifpQOgPSB/
	 oAYkmtZssYnS5qYqz9tcuLlGqOiOCsVoLLj3HrxMwS4JxXnc8tA10NW38MrDrGLn9iUx1
	 n5OOQqnQQtlrcDuhNBVYia+S/TYP0tPOYrHAfidHeZyaP1AKIi/16XosyJeWwPfoLOcHW
	 zfZdIvsM4KCYgZROfOf14OQDKbKbe+97hSXVIoZ3b6e33fcjmWtsiP15q/CrvJ84Plg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Os1k6xLz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF916606A338
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Os1k6xLz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8387D1F000DB;
	Mon, 21 Dec 2026 22:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892212;
	bh=U5bFAVGFylUFWk95xoLcZw7iiEY8CLCy1Z6X2kF/FWw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Os1k6xLz4ZvOCELZy32GZYx6FXomjNBk2Vwx9j5sSXHI61sITagbgFPGkjVQitb8M
	 wekh+mbUOzXCObMT3QuGZPVeOYZJ0z6PdW0PeBTpMqCLvvRAwXNIwEKgxycpGGQjpo
	 4rWwtBAyfHXssyoYC+S8sCHzcfQcw2GmqzP2x5wXU3Bv3rEwtXQXz+CHfNU25HGuh9
	 Sb4Yt8g/39C7I1Kp2XNfJ/pv3TwZUiXPJcJa9zAONR/0Z3Q6mLhCnPOh/7HqSy9soO
	 54PSJ/cnPYNHaP34ILiyXCPKMlvI4LevNaW9ar+GzDIq8AjqEcIN+KlDkYNE81JFiw
	 /C06fJRbcGukA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:44 +0100
Subject: [PATCH RFC 25/30] smb: freeze the reference count in
 __cifs_unlink()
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
Message-Id: <20261221-work-dentry-atomic-v1-25-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1323; i=brauner@kernel.org;
 h=from:subject:message-id; bh=qb4F+FwYhzqMabpf5FGXwqFjbfIDIOWpXSeYBcpPRx8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagS2c+Gb3joNYEaZKeewf9a/n7W3VYwSRGM+
 0+HA+DcqlOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoEgAKCRCOsFbVPuyx
 LZAaEADHU/bWkNQ693yOg4XM3HleJdnYhK4DswFc4PLmqfFJ1MnqTQtYefyxedut38RJYVum/j9
 gBGMJrKlADdhH8cVUSh4Rc1rIe7mG/qz4HfE7jriUNj0QM+IWV8/kZtaLHT6iQM2XwP83PG9nvP
 QHz4G5x2nA5F9CCAMOXXbndVm5tCxt8fFyq8J9W+NzscrMrf1JIjHk1fMLNL5ji9rvWqoYuEqWw
 e8Ir6/RvsujCR0SmmY/hfPTOu6YgdUYEu3ghVbw9u7XACoK4RnGYhKMj5y4B7o5/l0Xg1olwGoL
 5cTjDrH2EUSnbsyRHahBRkO18A7f31zQYSLVCvPz+AOvxQDaTKnVvd3/Np676AsAbwSvnhHcx68
 6xOIIMzOvs5FLD3iMTaprwAdSfiyGJ5C0fpdlQCz5xoVFz2l+nklKNF6ScuCosTLJglBYk4Izwn
 bw0ZtImltXBtlgYPSRYBe0+k+XPJFfzRtAYQVQQAMyi6Ipa2mr0UWh8hsGTJdOIdGs0ekN8+wPE
 lq4NOrzvLM4K7gsz5hYDt/oFp50Ey1kD+5axnQ1aonwQ0EpY135V+ljufoWm6WDPBCMhdwTB1Q7
 ++51r+jQLnluRnT34Ki8WHL9Dd9QFEa6+oKISoPvAiyjvMx5oL5hwRFanoiOjBd6TZUOj0IF6mT
 P9pfwhSM6FgKZdA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

__cifs_unlink() blocks opens of the dentry with DCACHE_PRIVATE and then
checks whether someone else holds a reference to it. If so it does a
silly rename. An open takes its reference before it checks the flag. So
it either sees the flag and waits or it took its reference before the
flag was set and is counted. That only works because a reference can't
be taken while ->d_lock is held.

Use d_lock_frozen() and d_unlock_frozen() to say so. Freezing the count
doesn't do anything yet.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/smb/client/inode.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/inode.c b/fs/smb/client/inode.c
index 2027f951d025..e41b1b12f63c 100644
--- a/fs/smb/client/inode.c
+++ b/fs/smb/client/inode.c
@@ -2048,10 +2048,10 @@ static int __cifs_unlink(struct inode *dir, struct dentry *dentry, bool sillyren
 	 * close.
 	 */
 	if (!sillyrename && server->vals->protocol_id > SMB10_PROT_ID) {
-		spin_lock(&dentry->d_lock);
-		if (d_count(dentry) > 1)
+		/* An open that isn't counted here sees DCACHE_PRIVATE. */
+		if (d_lock_frozen(dentry) > 1)
 			sillyrename = true;
-		spin_unlock(&dentry->d_lock);
+		d_unlock_frozen(dentry);
 	}
 
 	if (sillyrename)

-- 
2.53.0

