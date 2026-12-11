Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032891;
	b=wMXo+V9CawhcNj0cxYuxsO8bQNoSk/y6+U5utTAQ06MakZoamgOWdj4ai0TDEequGe7H
	 FCLryYDbmsxa8H0hdjbVnqLwNH+L3AqJRlUe+UHvRiVJwQTh8858MpsegWCUTAKfcKcrT
	 7mt3Q1Y5U5mWryQbV3eho24b6ij3Al6s+DX/QvP0kotp8q1SZnNNqitdMK1/7S5vpDvze
	 HRZ9xoPccq5uJFkc5eRFYIAUBEFl8VmIvO63TzOjwNJUT0ZGBdunrRU4h7EujArY3Mygx
	 84BTlYd9uJkawj0j5thMott1h9u/WNQSQxbjn/NBdGro/cXNQ6ajoGnv2pmqnQT6SbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=xFHzI4TiHgO2s5VF6LnP4kLeDGkN5i963JTNgzvf/M0=;
	b=PV/rBN4qVW3CXJwbaf/kHVpMbrNqSYw+8x8EA9ubi0vU7Hq3m+5H9gpIDaBZfQG3shwd
	 +/2FYbpkVOwRnKZos99ZI5Pfy7BBvpq0yjX74vqJFXT4SHc9T40qcsIGAFRK7XPDbK6/j
	 Qf6eQNRy/Rf+GFE0ZdIKmUGz7lg1njmvQ/LQjX0UYN4k5NgI9LjP0Aw7fRSwtK2yIYtki
	 T/2rMFN4MIYSa+oOnIm0M+K9bzD+NdJTJBdY4MRD6QtciFKW4B5zAvsc3RVroj119B5vk
	 8Mzc5XMJ10eJFkaH1treMiPCEikmkK+d3dht058dHxBgePjHrYhkQsDhdjB5StUbKzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZPwE7xr2;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87477606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 23:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87477606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZPwE7xr2
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b360828905so13164907b3.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 15:48:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797032889; x=1797637689; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xFHzI4TiHgO2s5VF6LnP4kLeDGkN5i963JTNgzvf/M0=;
        b=ZPwE7xr2sgf9HNnTaVH0vxOisRsefZSitueqb442gvzVZFUWNijxyKNiN8cH4AmO4C
         h5Przg7ydTMTMcSVhu5QA0b9rTcOInyFvgdXBJmMuUhactYR5zt7zuSqARFGkLqboi7/
         grICflP70pWUYOP0ey5eWyaTHgOi6W4C/SalfZ61UdLT50JvrFUm3sQ5QJ25yWlYIzhT
         8WbY64xlxnb4pG/X3NdpA+dInlZ+kYVZRRhOYmq0C3pzK4bk/aao5IdkXeant+UTxCfM
         iVVaKHw3+sW+LrXp2/yXn8Y4l/JYhJ+XxzbLvXyj1vwUznNif5KVsVkpnfa/f50ALoiX
         UMAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797032889; x=1797637689;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xFHzI4TiHgO2s5VF6LnP4kLeDGkN5i963JTNgzvf/M0=;
        b=NSsC+/tOc7dDn65+R08eU1pYpyUx080TGgxHER/ewQ4clJpXVap8+Jzbm3/9xFGuPb
         0+XI5Sz/VpdmcCOWVSIZDzxrCwh+8dZcL4eM22PHC4UF2PmrJTQtwdXfHiGtWTGlplMS
         BO7arR4WS94pbJmxZJjcpxn49Df29Ku3UDmo+bWtRVceBgEx3RgmKhlF3A6sQZnJ+s5z
         92WAOxb4q/QeHk2UW3EGb53k+ZNGaU3UhjCI/VNTnNmgKF4iA9FdeIArL1NarIA/jV65
         Lb0tcfIx8e95xbtsDdJkgiNKiazpNN2q09qm9c1GnT+sBlsUbqNCZ/knOtcivO6C8eIN
         HElw==
X-Forwarded-Encrypted: i=1; AL+hErFuhcl9Z5cO3GrRiWrdL/HGjRwvZqoIKYjdjM7otNsleYR/1ZDBcjbXft8ZeUX+V0/UsoSOrCvYdcDxqB0A@vger.kernel.org
X-Gm-Message-State: AB4q+uE2eAQnU5Z+oh0S5VqleOYSuaEqJ1fB3Orpf4X3NOsFt4khxhZs
	B/GQISnqKsJQ8kvn3vW1/1ypJQQV71oBVb2VCQgX60eZTfqFCZpaHw1zy7wBWrw1WII=
X-Gm-Gg: AZFdTZdVnZZ6anWOY/iECOH8rcdE7HcT8R7Uk6RK5KeXURvld18kvzlbiIhLXabXWw0
	liJjChBqA9N2Z3w3j5VebxlTzMFLkEEqEZ+EscPDua5db7PgEzcI4XjT5zR5zWakMo02yamRkbB
	2ekCAbneGUuAl7MaJ1XZr/++9zcl47Y0FSk7ns2yCuzYJAGcU9rsf/We49nS6i+CfQBkUelvGEM
	ov7foI3pD2F0exUjtwpQshYwNwNrqY64uwR37I7HBWi7q05NWpHiXGAJPSfy9R/H0aEgZO3vknK
	jLE8Pv7dBebwZ/hwHQfTZV1artXx9F/I5Qw+ENvrKjRmjN8TFz3tCL9D/HlLGK0inUu0Y+gCD3D
	730DqK67iIlZjwWHvBkIEkfsEki4aupecBfdwsTpcA+Z26y5je57cnG+2ykZVfV83EnhDjBghWT
	ByG4W/NLCJiIUcC73CFBLRBno5vPgZC8vFX4qTgqOJOCuiLQMr5QxLJKe5PeTTUm2yd7VkZTvK4
	GoFP17ijm2OAjk9A1+crBopy+0VtIgj6AZfIGo8M/kTIHKw9yuoQHQafGfh7GGAwnY1X1B+Ok9G
	PK/wnyegJ0/dPGlMgVTWuf5KJwq/bgUqvA2euduzY3rAdfqqVHU2uaMS5s755EOVnhXKE1Y1ZSB
	4qx2iuJdTFsd2A5UX6qoG6K+1ATnum2lzspn72RKJwsgpq1hm/KYSpjuHjacOQqGrbeomICyW5z
	fdB6csk8KswKs8ab0etdkRs2Ic431zbWbMZCuaXw==
X-Received: by 2002:a05:690c:c4f9:b0:8b5:f6bc:d6f8 with SMTP id 00721157ae682-8b75eacb00cmr21886397b3.51.1797032889455;
        Fri, 11 Dec 2026 15:48:09 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:1d2d:7088:668:af4e? ([2600:1700:6476:1430:1d2d:7088:668:af4e])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b5d0f9sm1988275d50.17.2026.12.11.15.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:48:08 -0800 (PST)
Message-ID: <72c965d35fcd1574f4387cb37a03a41828c1a1fe.camel@dubeyko.com>
Subject: Re: [PATCH v6 0/2] hfsplus: validate attribute key name length on
 every read path
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>, Andrew Morton
	 <akpm@linux-foundation.org>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 15:48:07 -0800
In-Reply-To: <cover.1796980840.git.kyuwon.cho@skku.edu>
References: <cover.1796980840.git.kyuwon.cho@skku.edu>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-12 at 06:12 +0900, Kyuwon Cho wrote:
> Attribute keys carry an outer key length and an embedded Unicode name
> length. hfsplus_attr_bin_cmp_key() trusts the embedded length, so an
> inconsistent key can make it read beyond the key buffer. Patch 2
> validates attribute keys on the read paths. Patch 1 checks the parent
> lookup after a node split, an older bug on the paths that patch 2
> changes.
>=20
> Changes in v6:
> - Patch 1: also check the result of __hfs_brec_find() in the parent
> =C2=A0 after a node split, in hfs_brec_insert() and
> =C2=A0 hfs_brec_update_parent(), as requested by Viacheslav Dubeyko.=C2=
=A0 On
> =C2=A0 -EINVAL, fd->record was -1 and the new index record went to record
> 0
> =C2=A0 of the parent, out of key order.=C2=A0 This goes into patch 1 rath=
er
> than
> =C2=A0 patch 2 because __hfs_brec_find() has returned -EINVAL since
> =C2=A0 commit 9250f925972d ("hfsplus: handle more on-disk corruptions
> =C2=A0 without oopsing"); add a Fixes tag for it.=C2=A0 Viacheslav's Revi=
ewed-
> by
> =C2=A0 and Tested-by on v5 1/2 are dropped because the patch changed.
> - Patch 2: say in the commit message that hfs_bnode_read_key()
> becomes
> =C2=A0 stricter for catalog and extents keys too, as pointed out by
> =C2=A0 Viacheslav Dubeyko.
> - Patch 2: name the size of the key_len field (HFSPLUS_KEY_LEN_SIZE)
> =C2=A0 and the largest key of a tree (hfs_btree_key_capacity(), which
> =C2=A0 hfs_find_init() also uses for fd->key_capacity) instead of "+ 2"
> and
> =C2=A0 "max_key_len + 2", as requested by Viacheslav Dubeyko.=C2=A0 The o=
ther
> =C2=A0 sites in HFS and HFS+ are left to a separate cleanup.
> - Patch 2: name the record indexes passed to hfs_bnode_read_key():
> =C2=A0 HFS_BNODE_FIRST_REC for a node's first record, and rec + 1 for the
> =C2=A0 old first key in hfs_brec_insert(), as requested by Viacheslav
> =C2=A0 Dubeyko.
> - Ran the same tests as for v5 with the same results, plus a forced
> =C2=A0 -EINVAL from __hfs_brec_find() when hfs_brec_insert() places a
> split
> =C2=A0 node in its parent: v5 leaves the attributes tree out of key order=
,
> =C2=A0 v6 returns the error.
>=20
> Changes in v5:
> - New patch 1: check hfs_bnode_find() of a split node's parent with
> =C2=A0 IS_ERR() in hfs_brec_insert() and hfs_brec_update_parent(), as
> =C2=A0 requested by Viacheslav Dubeyko.=C2=A0 A separate patch because th=
e
> =C2=A0 unchecked lookups predate the attributes tree.
> - Check keys per tree in hfs_brec_keylen() (switch on tree->cnid):
> =C2=A0 attribute keys get their own function, catalog and extents keys
> keep
> =C2=A0 the existing checks without testing the tree type.=C2=A0 Build
> =C2=A0 hfs_bnode_read_key() on hfs_brec_keylen() instead of a second copy
> of
> =C2=A0 the key length logic.=C2=A0 As suggested by Viacheslav Dubeyko.
> - Compute the attribute key size in hfsplus_attr_key_size() instead
> of
> =C2=A0 min_key_len + 2 * name_len.
> - Check the attribute key length against the record length before
> =C2=A0 reading the name length, with its own message.
> - Do not describe an invalid key as volume corruption; it can also
> come
> =C2=A0 from a driver bug.=C2=A0 The messages name the inconsistent length=
s,
> node
> =C2=A0 and record.
> - Declare the error code in hfs_brec_insert() on its own line.
> - Ran the same tests as for v4 (first insert into an empty tree,
> forced
> =C2=A0 hfs_bnode_read_key() failures, the reproducer, the xfstests quick
> =C2=A0 group) with the same results, plus forced hfs_bnode_find() failure=
s
> =C2=A0 from hfs_brec_insert().
>=20
> Changes in v4:
> - Read the old first key in hfs_brec_insert() only for a node that
> has a
> =C2=A0 parent.=C2=A0 v3 failed the first insert into an empty tree with -=
EIO
> =C2=A0 although the record was written, as reported by Viacheslav Dubeyko=
.
> - Release the nodes held on the error paths of hfs_brec_insert() and
> =C2=A0 hfs_brec_update_parent() and leave fd->bnode on a held node,
> through a
> =C2=A0 common exit, as requested by Viacheslav Dubeyko.=C2=A0 The older r=
eturns
> in
> =C2=A0 hfs_brec_update_parent() use the same exit.
> - Keep ignoring hfs_brec_update_parent() errors in hfs_brec_remove(),
> as
> =C2=A0 before v3; the record is already removed at that point.
> - Drop the duplicated "hfsplus: " prefix from the messages.
> - Ran the xfstests quick group on HFS+ with and without the patch:
> the
> =C2=A0 same tests fail on both, and the xattr tests pass.
>=20
> Changes in v3:
> - Make hfs_bnode_read_key() return and propagate -EIO instead of
> =C2=A0 continuing with a zeroed key, as requested by Viacheslav Dubeyko.
> - Pass only the record index and derive the record offset internally;
> =C2=A0 remove the duplicate attribute-tree check from the validator.
> - Add a corrupt split-node first-key test.=C2=A0 The v2 code continued
> with a
> =C2=A0 zeroed key; this version returns -EIO without modifying the key
> buffer.
>=20
> Changes in v2:
> - Move attribute-key validation into a helper used by both
> =C2=A0 hfs_brec_keylen() and hfs_bnode_read_key(), covering insert, paren=
t
> =C2=A0 update, and node-split key copies, as requested by Viacheslav
> Dubeyko.
> - Reject short records before reading the embedded name length,
> return
> =C2=A0 immediately after an oversized outer key, and report the name
> length,
> =C2=A0 key length, node ID, and record index.
> - Rebase on Ozgun Kultekin's v5 key-buffer-size series.
>=20
> v1:
> https://lore.kernel.org/all/179619831256.1663618.16544869010167759924@skk=
u.edu/
> v2:
> https://lore.kernel.org/all/179636379461.1106205.12507366887678809732@skk=
u.edu/
> v3:
> https://lore.kernel.org/all/179653694340.214440.16243261264542319861@skku=
.edu/
> v4:
> https://lore.kernel.org/all/179672579464.2041177.14929362768468661331@skk=
u.edu/
> v5:
> https://lore.kernel.org/all/cover.1796890047.git.kyuwon.cho@skku.edu/
> Review replies:
> https://lore.kernel.org/all/179643157800.1720719.12188333346797756271@skk=
u.edu/
> https://lore.kernel.org/all/179672376861.1719019.11774890849217871285@skk=
u.edu/
> https://lore.kernel.org/all/179676206879.3973704.14730123037880798430@skk=
u.edu/
> https://lore.kernel.org/all/179682193412.2013814.43212034135548396@skku.e=
du/
> Base series:
> https://lore.kernel.org/all/20261201094246.80197-1-ozgunkultekin@gmail.co=
m/
>=20
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>=20
> Reproducer:
> https://lore.kernel.org/all/179635949724.947420.1149298557052345751@skku.=
edu/
>=20
> Kyuwon Cho (2):
> =C2=A0 hfsplus: check the parent lookup after a node split
> =C2=A0 hfsplus: validate attribute key name length on every read path
>=20
> =C2=A0fs/hfsplus/bfind.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0=C2=A0 9 +-
> =C2=A0fs/hfsplus/bnode.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 30 +++---
> =C2=A0fs/hfsplus/brec.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 | 185 ++++++++++++++++++++++++++++-------
> --
> =C2=A0fs/hfsplus/hfsplus_fs.h=C2=A0=C2=A0=C2=A0 |=C2=A0 13 ++-
> =C2=A0include/linux/hfs_common.h |=C2=A0=C2=A0 3 +
> =C2=A05 files changed, 173 insertions(+), 67 deletions(-)

As far as I can see, the patch series looks good. Let me take yet
another look and spend some time on testing. I need to manage the
situation with patch series that is basis for your patches. I'll share
the results of testing ASAP.

Thanks,
Slava.
