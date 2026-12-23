Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992865;
	b=fBRZLsR6PF3LWVKT/UZaqRfT6v6tTyvfiW1CIJyH/gIvsMbD+xfaXG1Yc2XPow+vtohl
	 1B2dGStKgMZc5ElqVTu6iiIYS3dSWNnm28dVqSUQZ8pNBfCje51j35GXoqOYKifJVVIei
	 XoNyO69sKgClcJO1r+LZUKt++nBS+CpqHfV+bbj6eiZ4QsG6tmOqfd/+h92FOdt7gwInR
	 XriJ2Y5lLMjcWX680/9LVWgN9uol7Pk74Im3njpcKwE+Milcf/4bmI3+mjEkmjPyAIg0j
	 tyCX8w5Y+0DV/WGomW0J2FuxE3gYbwfRgoG4FiY4TZREqaU01iowhMECQhx6mguO9Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Content-Type;
	bh=7zYWQ6RoAr3x9+IbwOVMF2tS+HQ+pdLsT823kek8xe4=;
	b=QzpDm3Lzm7tHN32pG5aXyNVSWMdLOoQBmpGzk3Sil22hP7itj4DbIQTNxFo/BHNmTj0r
	 KpGT/siwMYRrzOo8VaQ+Ex1UC/44nTWov64qGtFq6P6gBJ2siZd910dtzegIKS7EQMfBi
	 O12WTUI7h95GdKlg+j4Vr/Wu9a98iq8EreyeSkRii/88EO9e+haeTRGEIw49HXPPmw6vj
	 wQ0NDq85gvJRh5oRE/3RJqfdRSop9WBhaavb8ZkJfGgr7NY5aejKNowQtwdq6dtGCY69Q
	 U/aIQHV1dpFMEE8/U2QmJhFRhqjOgiHTmj2Ip4n6+hFnQuZUypQzLgUISBTE6LIIGSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LdFXjy95;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC68F606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 02:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC68F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LdFXjy95
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4e778acdbc6so1440210b6e.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 18:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797992863; x=1798597663; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:mime-version:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7zYWQ6RoAr3x9+IbwOVMF2tS+HQ+pdLsT823kek8xe4=;
        b=LdFXjy95TuQuTtm06GVs0TqpGW4SNiDIoyQphw1fd8kcTuQuQkc3CK3vIpIvgZRUW0
         jqwpVpYtLEIp+V6U/eOqtLk07ERb/zBV9piFdhhj2KQpxnRsSO31/MmSXhPDgBEZgcda
         JCWfWUhwWRb/9S/7hsaMeP90ji50Q6SFaZr4i4rocl14ziYhzlql+0FPsBTVM4fzMbmr
         5WBuDLS7Vmc7E9QaTUP2D6LyVM2gtCj6hPXpwj7J4pEd6xwqP50epNphRmmi8nSKoZNr
         ssvyb973Z8t0lh/l2/vRiLPtubjolWqANe12CXZydXWVBlCa0XSfCFLWspJ2BvrzRfAh
         39yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797992863; x=1798597663;
        h=content-type:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7zYWQ6RoAr3x9+IbwOVMF2tS+HQ+pdLsT823kek8xe4=;
        b=vHEIKyHaoUDpfrtGs9HrbdbugNkg77wkiLcSMvHpdAPT8oldMk9r5CnOoizt8/hkA4
         of8Vhv85k2mJdmlAdW+/rUYr+HrsCbetvDMwBrGsOxd1MHxvS7oOfs/CwtseOhMqSBYh
         4lRFNbFl6gvL0qL0nN4t+vaNSy1GN51E3U7C7ZDnOIKV0mh23YLHLzmm45BprSQ1ppIW
         0ngdfeEDSCMdPdCPHKDzpyznPmR/EqysJU3fGrVpFY7ETE6AsM/1PTBBs7Xofn+/ar+q
         gGs84XITk72z1rtb3GM6Pm3tEYOLOAsTHjy7JuaYCmA/b17POvnvds63lajHkvnHvUkd
         PN4w==
X-Gm-Message-State: AB4q+uFz2j3B87P66lszUtEcYh+Vb8A1dVsifI36C0U9cmYYmNSXH1qx
	5nqH3gtholYAlPDNAS6R0x9/IdH+UNrIYypVx5HGJ3SA6RktISRqg0D1mzknBlQP42Qk+NhIKIs
	wZe9x64bIKQbyXkwYTNeNuQnJtz4iHgnan0tmJAO7ihoU7hd8zFLrJ7yZb9cf+LGwKmZzj1pgSx
	vq2TebZAAeDdXRGQ+YxXQT+ylgLDZzb8hOWDvjBmg94rCXhr9x88Q2Ez+8RZLPKAk3zEuDpp0PJ
	1vN2A==
X-Received: from iocny3-n1.prod.google.com ([2002:a05:6602:c743:10b0:9e3:5e00:891c])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:150f:b0:57f:36d6:6f42 with SMTP id 5614622812f47-589a451e3afmr3850531b6e.25.1797992863302;
 Tue, 22 Dec 2026 18:27:43 -0800 (PST)
Date: Wed, 23 Dec 2026 02:27:42 +0000
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223022742.3970804-1-zhenwenliang@google.com>
Subject: [PATCH] affs: take symlink_lock when printing the prefix and volume options
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-fsdevel@vger.kernel.org, David Sterba <dsterba@suse.com>
Content-Type: text/plain; charset="UTF-8"

affs_show_options() prints sbi->s_prefix and sbi->s_volume without
symlink_lock, while a remount with prefix= frees the old s_prefix and
copies the new volume name under that lock. Reading /proc/mounts while
another task remounts with a new prefix= can therefore print freed
memory. The remount needs CAP_SYS_ADMIN; the reader can be any task.
Take symlink_lock around both prints, as the symlink code does.

Reproduced on next-20261218 with KASAN in an x86_64 VM: an AFFS image
remounted with a new prefix= in a loop while six threads read
/proc/self/mountinfo gave "BUG: KASAN: slab-use-after-free in string()"
from affs_show_options() after 12 seconds, the object freed by
affs_reconfigure(); with this patch, 25 minutes ran clean.

This problem was found with AI-assisted search for siblings of recent
fixes; I have reviewed the analysis and the patch.

Fixes: 26a7655e6a55 ("affs: Implement show_options")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
Independent of, and applies on top of, "affs: don't forget the file system type
on remount" (posted 2026-12-21); the two touch different functions.

 fs/affs/super.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/affs/super.c b/fs/affs/super.c
index 0957af26652d..95d528086686 100644
--- a/fs/affs/super.c
+++ b/fs/affs/super.c
@@ -281,8 +281,11 @@ static int affs_show_options(struct seq_file *m, struct dentry *root)
 		seq_puts(m, ",mufs");
 	if (affs_test_opt(sbi->s_flags, SF_NO_TRUNCATE))
 		seq_puts(m, ",nofilenametruncate");
-	if (affs_test_opt(sbi->s_flags, SF_PREFIX))
+	if (affs_test_opt(sbi->s_flags, SF_PREFIX)) {
+		spin_lock(&sbi->symlink_lock);
 		seq_printf(m, ",prefix=%s", sbi->s_prefix);
+		spin_unlock(&sbi->symlink_lock);
+	}
 	if (affs_test_opt(sbi->s_flags, SF_IMMUTABLE))
 		seq_puts(m, ",protect");
 	if (sbi->s_reserved != 2)
@@ -297,8 +300,10 @@ static int affs_show_options(struct seq_file *m, struct dentry *root)
 			   from_kuid_munged(&init_user_ns, sbi->s_uid));
 	if (affs_test_opt(sbi->s_flags, SF_VERBOSE))
 		seq_puts(m, ",verbose");
+	spin_lock(&sbi->symlink_lock);
 	if (sbi->s_volume[0])
 		seq_printf(m, ",volume=%s", sbi->s_volume);
+	spin_unlock(&sbi->symlink_lock);
 	return 0;
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

