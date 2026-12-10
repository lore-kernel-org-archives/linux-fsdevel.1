Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910955;
	b=pUrxLEo8NaIQBrXrXq1llTO99CnFmOYzTVB5Kc3wDbmxk2k6TVtJCeUTFeApK68j8NGG
	 4fFhALdb5ZiwfLtASht40U2fb3mbVgtVQdu4kxACYlqFE3f5v7V629kLhHGQRMR5kCQiV
	 dPYEV8eGFnxztR6+MKG1gZVCRxJqXG2RbpmJVl5vmyG5Dm/ry/8v5GkkOGt/vbcqcRO2w
	 OhSiZnLMKlu8zwAaks2FHjSzIu1BaSUeCWpWDNJofMc88gCCFC3fZu5d2O5n8C+FyLaen
	 k/LtW7kijay07mZul5S49aJPu97sqfx9Cz8mN4EgumhBf7zi8LFh2v1Q2LKWl+9E1fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QlJI7J7Xp4nCYLj03JuQVVi66QgMuhlhWSbLuLXOFnc=;
	b=C0WPlPPGUePVYDpWdQr0z3pgzx7hNmd/KID5ZRKk1x5I1xsQLtKEZaXg9eF7NPY9xwDI
	 Pnun1NnrAhdGTpR3xtsOUH8+sIrjXchj9coQAzT57g8FFPPDJB/wn5/jokvVxGxmELTKX
	 YEEHKXe4b8bk8U9Eye2uyxIv+LtL609wmnBFTwk0fDP6GS1m0BrumY5mX3LUniklKNfhl
	 Xb0AbCOqCz+y0kWHpaZ0UFwlDXuZHMnNH/menOB8DItHtynnrOLOR9qaZH994c+kOIh9f
	 /shbmBB+MsMKzKddgeYTCl9sbDK9zoVbtlcRtPE1zcqF20IfSghse/X+OnQvyvI85gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jPdMHJSv;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83D9606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 13:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jPdMHJSv
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so599280f8f.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 05:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910953; x=1797515753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QlJI7J7Xp4nCYLj03JuQVVi66QgMuhlhWSbLuLXOFnc=;
        b=jPdMHJSv4df7SCuvy9r15m8xRM0nXo7I8ndGuw6jyF0usLA8cphHcBxWHDH6+Sx/gp
         vfDYxRJLkz3nCB3xiIAkuOZr1OeuSeOXgvh6P56GoSNNAqWwsWd71MOLYS6PfygaHVwm
         jb4Lp7Tj2EJk3OBmunjbYn28ZB3uW9xuwA/sZ2LY7ctDbZzufcwLNgRSd2NduBC66pOQ
         6bVlVOQYGy6ieNLIl3unDt2o7LVC/bmrvj4JniYjoqVrn3lgOXKlyv5J6Rka3PBgXnf5
         SF+bXRhwyKlx/bF/qhsb0AkC4gZ5U0Q2N4wqqXShQ8siWj+wO7zyDzCnwW7hB+BC7Raa
         53DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910953; x=1797515753;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QlJI7J7Xp4nCYLj03JuQVVi66QgMuhlhWSbLuLXOFnc=;
        b=pUuM5m1m//v4JO072rKRAn8ri0ss0H2uXLTXLoqdgii5oGc4p3V1rZbznBpbyglXq2
         7pGabPT8Fnd7ZYrNiGHhNUER5+Anc6vzAJ0hW6OgtQVi1Vf1Foni8wPEk8GgPC9e/89V
         tDmVuW3qxxmH60ogvbTdLkmNlIJtwejpH8VPgNmQgotTanMiu/iEQeqeXOWDJDBfREio
         Z62u4nqSL9Y3q/N/VL9aMDy8pyseDNuC4aLsyCm1m/LYi8Gi8pt0aIGs6oOAPxpohQJu
         Jy0RoE2K7tXXVQqYj6k+Y/3LmuGGAFRRW9hzID84goSHEOtSzuqvQCn+k2L4RhFtglqK
         mwLA==
X-Forwarded-Encrypted: i=1; AL+hErHa+qEgwmBYKBOBxu7vHwpt8EipCO4U6D47sYfW2/jeUGZ0C+v0D5EpPxiqwYy2Htnum+DpbcYM1HD2aHIW@vger.kernel.org
X-Gm-Message-State: AB4q+uHSqY9CJPuC/66yTo+GAwCGmQLEVM52SGJUt03xeiHSxeR5fpkn
	3i0Geg55MZm0OPOIQBLQhUFXV//cKA7z5OH8maCnIu6RhcPWxQ5pqtea0G7P9uVX
X-Gm-Gg: AZFdTZdAZBUWuMv/QrfoEBhw6mnCbzKtn5RYAYniPW6rzXw+Btq5BoxMambX4saPbIg
	ehVpgiBkWdLIMhNQqtKBh8tWSxnHR1ENBP4aapX5g9e7AHMdPSC5ESgdYMB1YW92vw6qmxyNK9u
	K2VPIqrVzvCFFB5Rt+BubQH/jJyxCHOXiQVdNruqNdnk80TK7N+9Xd43Z3zzX+E250sDXE4W527
	oTyH5OSo1MHGnSYSFln3UwRbp55Wg16csjiTtyOnkp5M66C6Z2Uu+vP/t+5FmVhGyfEreFkVZVM
	zenfsLiZ1PIp1Ysigbt9JshifYFKApL2VytJ6fYNbwf4CIVwnca/T+LBIyMwqvMKLwpKhCoMK/L
	3Opm4PwSVAxUDvTMoiseInb5moUO42oPg4Zv9F0+axiveEajguT4WRas/ac9RiqlOznxA+qhuxf
	xGXvmXfW3+9f/JaPcCJQXjU+B4paJyxwY95aJDRbikt6iE5cNHHQ/T+S3u7otdPNqVhYXRCdizm
	0/7TLtU0rLfAOJrjG5h77N3Z3GK6DiAb/icKN3+75Uyrh4I2e1tvZfysfrHwm8fS/USQhd/HyTO
	sorFf8FCt/BdpnPmkQD7MwV6M6+rOhIf7EYs7ePJiad4Qgwm3Ou9AWIqPoqoxxRzUr1U
X-Received: by 2002:a05:6000:2304:b0:4dc:8859:5b17 with SMTP id ffacd0b85a97d-4e1ba0874bdmr5048468f8f.23.1796910952865;
        Thu, 10 Dec 2026 05:55:52 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02df9eb39sm13307427f8f.36.2026.12.10.05.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:55:52 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: brauner@kernel.org,
	linux-fsdevel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	bpf@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	Daniel Borkmann <daniel@iogearbox.net>
Subject: [PATCH vfs.bpf 0/3] bpf: Use the xattr kfuncs on six more inode hooks
Date: Thu, 10 Dec 2026 14:07:29 +0000
Message-ID: <20261210140734.994655-1-a.s.protopopov@gmail.com>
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

In shirudo we need to attach sleepable BPF LSM programs to six more
hooks to read xattrs there: inode_mkdir, inode_link, inode_set_acl,
inode_remove_acl, inode_file_setattr and inode_copy_up. Just adding
them to sleepable_lsm_hooks is bug-prone: their callers hold locks
which some sleepable helpers and kfuncs take. An attempt to address
this leads to too many cross-subsystem changes. So patch 1 introduces
read-only sleepable hooks. Programs on them may read xattrs but may
not call anything which can take these locks. The six hooks are added
as read-only.

The inode_mkdir and inode_link hooks get the parent directory as an
inode, and there is no kfunc to read an xattr of an inode. So patch 2
adds bpf_get_inode_xattr(). An alternative is to make d_parent a
trusted pointer, but this is also bug-prone: it would be trusted on
every hook, and on hooks which don't lock the parent a concurrent
rename can free it. Patch 3 adds tests.

The previous series, which went to bpf-next and added hooks not as
"read-only":

  v2: https://lore.kernel.org/bpf/20261204155438.1413411-1-a.s.protopopov@gmail.com
  v1: https://lore.kernel.org/bpf/20261203134411.1092433-1-a.s.protopopov@gmail.com

Anton Protopopov (3):
  bpf: Let sleepable LSM programs read xattrs on six more inode hooks
  bpf: Add a bpf_get_inode_xattr kfunc
  selftests/bpf: Test xattr kfuncs on the new sleepable inode hooks

 fs/bpf_fs_kfuncs.c                            |  46 +++++++-
 include/linux/bpf_lsm.h                       |   6 +
 kernel/bpf/bpf_lsm.c                          |  36 +++++-
 kernel/bpf/helpers.c                          |  16 ++-
 tools/testing/selftests/bpf/bpf_kfuncs.h      |  11 ++
 .../selftests/bpf/prog_tests/fs_kfuncs.c      | 103 ++++++++++++++++++
 .../selftests/bpf/progs/test_inode_xattr.c    |  87 +++++++++++++++
 .../selftests/bpf/progs/verifier_vfs_accept.c |  13 +++
 .../selftests/bpf/progs/verifier_vfs_reject.c |  22 ++++
 9 files changed, 336 insertions(+), 4 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/test_inode_xattr.c

-- 
2.43.0

