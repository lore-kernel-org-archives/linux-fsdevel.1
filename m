Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466809;
	b=stugUHGvk+alK1lBcEVqFLljGeHCRNeEqokWnZgZFueDldO79EbGvqz8OPI3nPhdKWLg
	 9s5IJjx2OUMTKtFHzfU+p6wCZVFYa5MEuEKlpcvflZeAZzNxYCkIjiXh0gKJ2J74emJnb
	 hHWhjG54I7TuZWqjIp6D/X68Jpi/GPzIvAtTqwgYBFvyU/zSjBBzJWaw5Xp93mwem+nDD
	 GS2zKjAC5127FlgAEuF9j7HzBa05ArGAwQeC8BvlWKGpbS2XP5e7cHtzaH9mOLpWI7StP
	 qmzWoAODiEq0ZW5p3fyamGyVYViE3L4FywSigi+BRblcXR73L1LHm1M2IwyD9weCjXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466809;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2xr7xsmVxP2DuLD0X/t2kA4ReBQjWiTCXhlfYbYCfUo=;
	b=MmRovTYjEjx7YvEsJKexaiLsGkCY7E4t7Wk595MYmJnJeX4T/bM0pOTpxBNUcrlyiIS7
	 SogyzzNmA83FecRE7b0IGKCiPbp7bq4ilM2lR06CXl1coeYAamF9WBzcm092MDJWphTME
	 fnx1A+J6ZnFO/4pavhwN/cMuIs7Kyr/+zTJwWEeLTjKwsLXYv9bSJA6px2G9lVS3ci5XS
	 edqsEzda5t3GYm0DhTBetHYY7mbqFd5nQoztYQyFDjCVJVRnB3fPjxye55bfAzHzWxuf8
	 Uek2w/Q1S+Rwo9AsF8i1bj++gFz2trivfsJNpApxdx8X/dgKuUQqvPs5fhZof6nAJDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BwEuxF2P;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8B5606A686;
	Mon, 28 Dec 2026 14:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8B5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BwEuxF2P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=2x
	r7xsmVxP2DuLD0X/t2kA4ReBQjWiTCXhlfYbYCfUo=; b=BwEuxF2PZlUjujsoXb
	OgSaov3/QdmqW/lw2CdeGShtaUcblGpUQFpCCqMsp3aHqmqQUO2PWaX6JCNMCuf7
	1EtAg7heYcA83QOf2TLkQv8Uk3MaS0e2DwaQq+SBSZKYwhadmfxjr1AR/MvH4MPs
	KAmTVfEJjN4mLZYhtiiMhy5Fo=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnL4XjbDJr111GSQ--.6228S2;
	Mon, 28 Dec 2026 22:06:27 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: brauner@kernel.org
Cc: viro@zeniv.linux.org.uk,
	ptikhomirov@virtuozzo.com,
	alexander@mihalicyn.com,
	jack@suse.cz,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] fs: require mount authority for restricted fsmount
Date: Mon, 28 Dec 2026 14:06:26 +0000
Message-Id: <20261228140626.3605826-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDnL4XjbDJr111GSQ--.6228S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ary7Kw4DAFW3KF43JFW5KFg_yoW8XFy3pF
	1SyF9xKr48JF1xAwsrAFs0k3ykurWF9a15Gr1v9345ZFyDuF9xu3W3ta4YqF4UCa43Za1k
	XFWrJ3yDXryUXFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j4HqcUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwO6yGsybOO9+AAA3t

fsmount(FSMOUNT_NAMESPACE) checks mount authority in the caller's user
namespace but skips may_mount(). For filesystems marked
FS_USERNS_MOUNT_RESTRICTED, fsmount() then calls mount_too_revealing(),
which relies on may_mount() having checked authority in the mount
namespace. A caller can otherwise create a fresh procfs or sysfs mount
without the required authority in that namespace.

Require may_mount() for namespace mounts of restricted filesystems. Other
FSMOUNT_NAMESPACE mounts keep their existing permission checks.

Fixes: 5e8969bd1927 ("mount: add FSMOUNT_NAMESPACE")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: The supplied patched-guest log reports that the procfs
        FSMOUNT_NAMESPACE reproducer returned EPERM and did not expose the
        masked procfs path. Its kernel log identifies Linux 7.4.0-rc7+ but
        does not record the source commit.

fs/namespace.c |    5 +++++
1 file changed, 5 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index 24c3751203d72..0460aae9bf71a 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -4861,6 +4861,11 @@ SYSCALL_DEFINE3(fsmount, int, fs_fd, unsigned int, flags,
 	if (!fc->root)
 		return ret;
 
+	if ((flags & FSMOUNT_NAMESPACE) &&
+	    (fc->root->d_sb->s_type->fs_flags & FS_USERNS_MOUNT_RESTRICTED) &&
+	    !may_mount())
+		return -EPERM;
+
 	ret = -EPERM;
 	if (mount_too_revealing(fc->root->d_sb, &mnt_flags)) {
 		errorfcp(fc, "VFS", "Mount too revealing");
-- 
2.47.1

