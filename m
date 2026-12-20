Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792865;
	b=PNaL8SCtVXjQCLPkE/jo8QQsIF9LaxbJdnTIuJyx3Nr6Y0JuHglS3VFLgkDoZye1zmQn
	 DMRL04HfHo0YmK1+pCriV4qtHbU2xoJbhgWtPvbkiQylke8wiQscO1pm5tEPm40+dVAze
	 btQRLyNXKutKLTo6LxJkoeJkwA5j9L9rEJEvM07MHQyAhXZTZY9d1idJxoLvAp3kFdeBc
	 7g8ZUwdnJBeV6pchRGktbCy/FvWrRyoqASKKyuy1Pc/yjvncc4kAw8nXLsQz3vpBXzMUL
	 KdpEk3SZG47mmT1fWkeKyuJmsccsEA9Rg4Xurf75RzJCndWA6ArZtUxgieziIJzB9zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1SBQgqVjDgc3JF1VfsIGsBsM37/AvV3VKls60n+M38E=;
	b=uLxAy6MjA24MobXlqNv9O1Ur4g4IfPPQJDKimFtjPsukOq7lFJs3KQNJO0uXLpdpdzHp
	 i1HnCJI6j2gsHd3RYe/OzeC297GHnCKwX+HXE8ksz/HW+UYh7LemyRR3Zn3U/BMwe6GdN
	 6n48wzTLQfw0R/UY25EQbNTZO/l0J/xXErpWPAQ4yyjPgU78Xb5MDICuLSmFLRh8TlIUj
	 iKkvmcLMTsnXHaiQ/u5BZbqQx6zs+5xG4fe4J6/06vSOVMo3YAID53ALeIclz8DkxGP6M
	 P5XfKz2g+KvQ/P+ghj3ZnFHnndIvxzaugZwu4GQgksvKb+5PYzrqhDkGcFelhAEx6uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hL6/OxeA";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3694E606A31A
	for <linux-fsdevel@vger.kernel.org>; Sun, 20 Dec 2026 18:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3694E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hL6/OxeA
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86473d9d91eso1600480a34.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 20 Dec 2026 10:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797792863; x=1798397663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1SBQgqVjDgc3JF1VfsIGsBsM37/AvV3VKls60n+M38E=;
        b=hL6/OxeAUUWUeNAz7HwmuosSZOJPhwGc5TFscTCH8RbUURkBVGZS1z2wH5VP6Pzxni
         A02C7+u3FZqeDbV6UsTjcFk2dIj1nfvHI1qj6B8CafNX/CZ+Pj9jk7ZOzd7496B82Am2
         N/D3lqJKTOryL2fdoXubJML8gtLBUEn9spNhV3Tmf7WIe7AQ8gHbw2pmxPU7uXBFMpqs
         GbXBDptWEJfuDeyftfBgupAe6dS7PRWXToYhOdS6PJhKCkrYz5XtbvXUw6iSZkmAWVwC
         EvSKQ2Tb3BeGeB9m7S5mV1JAvO01iQnN2vIO75bI1qKs3Q2WtehFFm1MahfWl7Zs7UxT
         K/+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797792863; x=1798397663;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1SBQgqVjDgc3JF1VfsIGsBsM37/AvV3VKls60n+M38E=;
        b=ltWtJCvRKZzrMvEizxtNbMqkbIVUV0lICX6uTuI1tglIthxHfvc0YMtXs3gBwV3WVW
         /jvDQmgIJIdWmpvkKcD7o3+MLoWwqQyA65JP5pF4m0yiYH0SEwOJ4aHFEBnRY46BTOtc
         g+r77ObAygxkShxAlpHrQrbqmqwN6fBybl2/0WhzDoZxkuBb16VwiWwQHQLqDeO/IYMe
         7g2LeFuYt9nuofErx0mub53SYime3deTcEShy44NP+NETxnAKr8SD9e9F60r7zKnE9uL
         N2e9jP0gvunZQLySrIIz6NcpPFVjFFHPwmtqJnakH90sYcsBr08PkLhP6vdnfhZ2dj+T
         usDA==
X-Gm-Message-State: AB4q+uHDULT78LWHlJk6t7VDESAnLe7kpouuxoo+Kgtp+uJRdt0t0/CC
	+Cd7g4lKAn0GGM9G4vxkTN7ykswxAWzHmUO3CV2qFxOeCX5C87rusf2n
X-Gm-Gg: AZFdTZcqR6mplXOV/cGwSCXx7YSxgZV6cVubAHCZrAEGtLyCfw03LjBbMNCbr9EZefA
	688c8UfLJtg1eAnAdkM1EQfUK9bzN9kXzJTENMr4YI0ATf8iZCY8i5b6OHmkI5yUHyoRmC6VVQz
	/G+WwwpyVnELZfGeKC/hkCUCc1XnDUpWsdCKwhZZAtcbfECMMNwHtkAzMMeKYWgDS5c9j4/ix0u
	cjasUOs6M0l5A5Dz2gBzLWxF7754T7nG4TRU8cVPgI2bVSKr4OY1MXVvC90qM+V/xAG+CaN5JFS
	K3g++p9dyGjIlCVUP3cnKCj2NGQeTo+gFIV/iLMYmn7uNXsBi9LmZmNpp3CqxyonHriIg4HrWF/
	Cxir9yqTf56BWcEL7/nA8ISHTu3pwdIkfdiRjBumlsrWDG7C+cNKeT/gm1Inc4wS/Xn9D4W+O60
	iLJQOGnfwwX1nMBT3pwRdOXm/rUMWXjEZ3AP9fMicgyW+cG9N2frx7PBYmz7a+bP1yk+5ujT/q+
	NZiB2TKwJFRxyY2RDJE58MDoX2HkD061Ok72nUGbwQLrwgIGLfquziULyu+ATzxklBCrDlsCI2X
	3YA3f9DdIFyw0bG4Yn8bKQvMwpQ5E0RxoPXf+FqMuBGVhdeie7XI5EhVYQ/YMah4+JHz9qt/Ox/
	4AQCbgZyTYiGnv0daOmJEDsgmQzrEKXg3fOz3WS8=
X-Received: by 2002:a05:6830:82ee:b0:7fa:ab72:9e04 with SMTP id 46e09a7af769-8664e8cc05fmr3271897a34.28.1797792863118;
        Sun, 20 Dec 2026 10:54:23 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86659ba63fbsm3165158a34.15.2026.12.20.10.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:54:22 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: David Sterba <dsterba@suse.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Marco Crivellari <marco.crivellari@suse.com>,
	Eric Sandeen <sandeen@sandeen.net>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] affs: reject a reserved block count above INT_MAX
Date: Sun, 20 Dec 2026 18:54:19 +0000
Message-ID: <20261220185419.3912574-1-bailuyao1997@gmail.com>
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

The "reserved" mount option is parsed as a u32 but stored in the signed
int sbi->s_reserved. A value of 2^31 or more becomes negative there.

affs_validblock() then accepts every block below the partition size,
so a root block given with root= is still accepted, and in
affs_init_bitmap() the subtraction s_partition_size - s_reserved wraps.
On a device of close to 2^31 blocks, s_bmap_count comes out as 0.
kzalloc(0) returns ZERO_SIZE_PTR, the bitmap loop is skipped, bh stays
NULL, and the code after the loop reads and writes through bh->b_data:
a NULL pointer dereference on a read-write mount or a remount to
read-write.

With 0 <= reserved < partition size, which a valid root block
guarantees, s_bmap_count is at least 1. Reject reserved values that do
not fit in an int when the option is parsed, the same way an invalid
"bs" value is rejected.

This was found with an experimental script that looks for a pointer that
is only set inside a loop and is used after the loop without a check. We
wrote it for a research project that turns review feedback on earlier
kernel patches into search rules. The hit was then checked by an AI code
review agent, and I confirmed it by reading the code.

Reproduced in a QEMU guest on v7.4-rc7-58-gdb76e4b3b62c, on a virtio
disk of 2^31 - 1 sectors (a sparse file) with a hand-written boot block
and a root block at block 880:

  mount -t affs -o reserved=2147483648,root=880 /dev/vda /mnt

  BUG: kernel NULL pointer dereference, address: 0000000000000028
  RIP: 0010:affs_init_bitmap+0x28a/0x370 [affs]
  Call Trace:
   affs_fill_super+0x45f/0x6c0 [affs]

With this patch the same mount fails with -EINVAL and "affs: Invalid
number of reserved blocks". A read-only mount without the option and a
mount with reserved=2147483647 behave the same with and without the
patch: the first one mounts, the second one finds no valid root block.
The remount case was not tested.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: de25e36d83fc ("affs: convert affs to use the new mount api")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 fs/affs/super.c | 4 ++++
 1 file changed, 4 insertions(+)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test program used for the reproduction above is not part of this
patch; I can send it if that is useful.

The Fixes tag names the mount API conversion because the u32 parsing
comes from there. Before it, the option went through match_int(), which
accepts negative numbers, so a negative reserved= value gave the same
negative s_reserved; this patch does not apply to those kernels.

diff --git a/fs/affs/super.c b/fs/affs/super.c
index ed8225b3c93d..7bde1809731a 100644
--- a/fs/affs/super.c
+++ b/fs/affs/super.c
@@ -237,6 +237,10 @@ static int affs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		affs_set_opt(ctx->mount_flags, SF_IMMUTABLE);
 		break;
 	case Opt_reserved:
+		if (result.uint_32 > INT_MAX) {
+			pr_warn("Invalid number of reserved blocks\n");
+			return -EINVAL;
+		}
 		ctx->reserved = result.uint_32;
 		break;
 	case Opt_root:

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

