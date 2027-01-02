Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903841;
	b=3w7+zUPaYJ6xlX60ppZvd4DkcVSOm0VOTkIS23OoT03D1IRIxHv+8G7GrqlRCvCSg3IF
	 v2xXyGQ7VR5iZB4YPtDIe0r1svzsRhXTMj8TZcq/Fcw4uo4v4NPexM8472+d1e5FuhwV0
	 uxkJ1k/kbDfqV4AbRtUooHDrfrBkpjg2cuDzZPSXVLzToJgjZMZLkEMMIMW60hmu+oeTS
	 6sVro4HK1IENg+4+I3XJy/GS/gyBK5YccOQE1Vs30/LNW5cZPUSCqnnfcUX9s0+jxxX/9
	 9u0jS7xV+K29MvMezegv/cK+uaQ6WF7epuiDtC75QL9RZlhQ6bINa+xrSMLHa3xn1+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903841;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FbTZnwQ8c97iTX/pCSCrfev0DrY607aBOotKQns/LBA=;
	b=cCPwd6btYeZ/9QfpFBzUAAEIYQjCjc0kJwQtxxXVsAt85sdCEetndYx0a5PzORwOcx9d
	 613OF31QUTYRWQY9H88bQP1Tw/TzhZjF3RELvN1Ii3OjTJYtJtcV9FxC/NYFHuiy5ZMC8
	 jjTB898ZSYp7z7wLigKtcoj9B8MENsFY0XiG3okHW90jFllJ8hEz6tAmOiKMo5WZxn/0H
	 FoeLOkqVsLG5dHu4o215aGLHFT0rbyEqFBoYD7Y/DNB5kA74hEaYbLkJAn2bVGL4R+rjH
	 nyAFYMlorYJmNHDtWYC7o1vIXBI1vyruEMpJCxzAf8I0Jv7vm1uBBT+pO25ydKl9Hxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YH4wU+rc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDBE606A68C;
	Sat,  2 Jan 2027 15:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YH4wU+rc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903841;
	b=hCVJl6IDkPm839essg+luUbZMB+BIXf3rmUmIBhGS58JLaZXuW53IlavUmCOY6q9TQEU
	 7qVOpLFvkudMHNHn4ByyP90NYXqLrtBi00JEOKco7E1gcM4CRW0mVyNOIGEHoPXV5xjaj
	 jlIhkczdYvESK6vgDtYiWsrN09LcjCx1NJpTi9a75o/lcF01I7vY3UtXtk2Mv/8DWivbY
	 6wJl0udT8HQt2KfL+InR8oqAvGKrH7tyq+Ok8Dtb/5xxi3iNrx7vgZC9ltBS9T6ykBt9D
	 IqLQS++ljG7JBwuLGOE/0Te9c0kWJPVipJZvnN9Iy3FKrvaRbeVQrUo/Y0zGr9k7eXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FbTZnwQ8c97iTX/pCSCrfev0DrY607aBOotKQns/LBA=;
	b=HJ1PgHRURtDlQFEf0f+Yo8y/vapFGy2sYHfdMdd9YvoYNIGsvvzh0sDmBbi2XTfV6u3S
	 twv46/x5gLzjD2ZwPGzWHDlzcPgMRa98Pj0OI4yIzQRADKTFtluPiGCDcHF3zjWtjH6hF
	 E9cfGU+n8s4YQP6JXAbkFXoj2EnpzveTrZPca3rZoNNIykkiBNL/AH1LgxDqytfOt3+ul
	 YymN5U5ydb7N+585RbqjPc7l56FZmoGWXuC+iZyUEQeUhO1UT7gXGMEBmkIs71lzqhs6n
	 1HxZedcv7QF6m2jrbesamkfEI2Y9UkMXzInXlCuIot+RV5pfsFCIfyMRFIJXxLH6QVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 26DAF1F000CA;
	Sat,  2 Jan 2027 15:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903841;
	bh=FbTZnwQ8c97iTX/pCSCrfev0DrY607aBOotKQns/LBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YH4wU+rcVibO4OO8Vzg4+q75rIACxw7MbZu6Wq07D5XRlg+pJR/56yxCLnAIgOQ0A
	 M/2KjqKXpOTWSO9iaqltnn1p10zFqXojxIm5J3fbX099FllM8XIZHfIH/mUkxAEQKi
	 jC9vjl/i8s8LXtmVIgAMPHR+2HPvvommmR+O+SDTyRPNN5RD0oejhDVZH7VzV1Kp8P
	 mwF9CxilaHF5lRvPzWBwmHUkI+4/FMxwR2q7bDCTqoqkt0WhgZtuINdgXGJwyLsfEj
	 DDpFaybUnTtgekfJkHfX/5zu6T8oyT+E4dcFiIlVo3+0qPQWOtFozWafBFbBC40rKW
	 Eyie3jXd8tXWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A3149595F3;
	Sat,  2 Jan 2027 15:30:40 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:26:59 +0000
Subject: [PATCH 7.4.y 01/10] exfat: keep the current mount options on
 remount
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
Message-Id: <20270102-exfat-data-loss-7-4-y-v1-1-baf50db3c0d7@gmail.com>
References: <20270102-exfat-data-loss-7-4-y-v1-0-baf50db3c0d7@gmail.com>
In-Reply-To: <20270102-exfat-data-loss-7-4-y-v1-0-baf50db3c0d7@gmail.com>
To: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Sasha Levin <sashal@kernel.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Chi Zhiling <chizhiling@kylinos.cn>, 
 Youling Tang <tangyouling@kylinos.cn>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Christian Brauner <brauner@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, exfat@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Artur Serhieiev <as211303@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903838; l=4161;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=2LnqRnoHajgWNrpWY2eOtDNaLgl3UPTvBDuN7VhW3Q0=;
 b=pVvz5P79UQrfN3UglYHroDrS3QjWtNhzP6/PQddZGKAUAT+7++ei8ky4/0gtY5F2BxXSQVHin
 SgO/UtYowIUB+9iEEXb6Kf+HupptA90MdeHqTcZ8YBEisV2fKcB9X5T
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com

From: Christian Brauner <brauner@kernel.org>

commit 13ee61357f311e1761b3d89ad7d784976708f92d upstream.

exfat_init_fs_context() only inherits uid, gid, fmask and dmask for a
reconfigure. But exfat_reconfigure() refuses to change iocharset,
keep_last_dots, sys_tz, time_offset and allow_utime. So every remount
that doesn't repeat a non-default value for one of them fails with
EINVAL, including emergency remount (sysrq u) which passes no options at
all. And an option-less remount silently resets errors=, zero_size_dir
and discard.

So start a reconfigure from the current options like gfs2 does. The
iocharset string stays NULL in the new context because
->init_fs_context() runs without s_umount for mount(2) and a concurrent
remount could free it. It's only compared if the remount names one. A
shutdown turns discard off for good so exfat_reconfigure() keeps it off.

The next patch stops exfat from setting SB_RDONLY after errors. An
errored exfat then stays read-write and emergency remount would run into
this as well.

Fixes: e6fd5d3a4317 ("exfat: support modifying mount options via remount")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261113-work-fs-sb_rdonly-v3-10-0be92bb73709@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Artur Serhieiev <as211303@gmail.com>
---
 fs/exfat/super.c | 31 ++++++++++++++++++-------------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/fs/exfat/super.c b/fs/exfat/super.c
index 4943cef97..44d200000 100644
--- a/fs/exfat/super.c
+++ b/fs/exfat/super.c
@@ -797,14 +797,12 @@ static int exfat_reconfigure(struct fs_context *fc)
 		mutex_unlock(&sbi->s_lock);
 	}
 
-	if (new_opts->allow_utime == (unsigned short)-1)
-		new_opts->allow_utime = ~new_opts->fs_dmask & 0022;
-
 	/*
 	 * Since the old settings of these mount options are cached in
 	 * inodes or dentries, they cannot be modified dynamically.
 	 */
-	if (strcmp(new_opts->iocharset, cur_opts->iocharset) ||
+	if ((new_opts->iocharset &&
+	     strcmp(new_opts->iocharset, cur_opts->iocharset)) ||
 	    new_opts->keep_last_dots != cur_opts->keep_last_dots ||
 	    new_opts->sys_tz != cur_opts->sys_tz ||
 	    new_opts->time_offset != cur_opts->time_offset ||
@@ -815,6 +813,10 @@ static int exfat_reconfigure(struct fs_context *fc)
 	    new_opts->allow_utime != cur_opts->allow_utime)
 		return -EINVAL;
 
+	/* A shutdown turned discard off for good. */
+	if (exfat_forced_shutdown(sb))
+		new_opts->discard = 0;
+
 	if (new_opts->discard != cur_opts->discard &&
 	    new_opts->discard &&
 	    !bdev_max_discard_sectors(sb->s_bdev)) {
@@ -823,6 +825,8 @@ static int exfat_reconfigure(struct fs_context *fc)
 	}
 
 	swap(*cur_opts, *new_opts);
+	/* The iocharset can't change, keep the current string. */
+	swap(cur_opts->iocharset, new_opts->iocharset);
 
 	return 0;
 }
@@ -849,23 +853,24 @@ static int exfat_init_fs_context(struct fs_context *fc)
 
 	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE && fc->root) {
 		struct super_block *sb = fc->root->d_sb;
-		struct exfat_mount_options *cur_opts = &EXFAT_SB(sb)->options;
 
-		sbi->options.fs_uid = cur_opts->fs_uid;
-		sbi->options.fs_gid = cur_opts->fs_gid;
-		sbi->options.fs_fmask = cur_opts->fs_fmask;
-		sbi->options.fs_dmask = cur_opts->fs_dmask;
+		/*
+		 * Start from the current options so a remount only changes
+		 * what it specifies. The iocharset string stays with the
+		 * superblock, see exfat_reconfigure().
+		 */
+		sbi->options = EXFAT_SB(sb)->options;
+		sbi->options.iocharset = NULL;
 	} else {
 		sbi->options.fs_uid = current_uid();
 		sbi->options.fs_gid = current_gid();
 		sbi->options.fs_fmask = current->fs->umask;
 		sbi->options.fs_dmask = current->fs->umask;
+		sbi->options.allow_utime = -1;
+		sbi->options.errors = EXFAT_ERRORS_RO;
+		exfat_set_iocharset(&sbi->options, exfat_default_iocharset);
 	}
 
-	sbi->options.allow_utime = -1;
-	sbi->options.errors = EXFAT_ERRORS_RO;
-	exfat_set_iocharset(&sbi->options, exfat_default_iocharset);
-
 	fc->s_fs_info = sbi;
 	fc->ops = &exfat_context_ops;
 	return 0;

-- 
2.98.0


