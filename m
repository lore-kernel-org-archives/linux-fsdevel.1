Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634645;
	b=0u5wEcuqGc6B8dBepoI7PuzJGOSpiadd+sqoRmn/kp749o8cC1vW6g+xFQ8OhHTJsbHp
	 fwpQBB9yH4RWPvMF8DpSPF1IytbURxExApb2SjA27cXvxRsoraUaYgVvS5J8HMPHBcJIq
	 EC/WtWk3SzO/QpzsG5vF725ab6IED/3IEousUq1wKxgK4tIck4cnIGUTPqMNBae77AdgC
	 PoR/OgF4RwP7WeKz1NbyEvm9i7ONY4iLPvb7hnfoFF+ZT37xfI5kJf1OYWbBXfaMnJq37
	 5oVCA5ulM9AdbcZZ36smmRZ3vackrAnflVSp7ioQO4kJb88HGAuEtV9apNN0etc35uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Eoq5MDJCgXlD+rLN2Z3YJUnB9y8gjCTa+o7FG3A8z2w=;
	b=qehqPH4PngnzdrK/ud1ZY3OsW8608j4JvN4b/NctqXkMU4DUJZRR0Hz4FFa7a/dhzlJ8
	 mWCsv0XFB3neVASIkO95d1FT6mW8XDM4orXnACrjaECHhn+t5cWN79TARiNCVqw28pJMy
	 Rm/wtQ83o0OXdOqX1ji2zxxteujj0YuwDYjfF8eZ3ujAMRPFag3LfXkdogjzvcVdJTvLp
	 zLzd1LsU7krR7+1PZsTO2lwlQ+6WapVsRJh/sSSvU/pOeN6F448ec+SK5iBxQhMxECi0M
	 TaBoPq+DhxPi23LZqE0hCjY6m3wk5kIzq9CONoMAF605Iw7r9TU4qULZX2KZoI7psQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=beFc7Eq6;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B64606A32E
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 22:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B64606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=beFc7Eq6
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7bf894fecso11241257b3.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 14:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797634644; x=1798239444; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eoq5MDJCgXlD+rLN2Z3YJUnB9y8gjCTa+o7FG3A8z2w=;
        b=beFc7Eq6rqR9lOtvsqjiYVrSxP58ty+TZGa4YEnWKALO43nUtOQinJKHzU12mQAiHI
         DB1n+1ao8dR3m8hY7UO2osLaGYgVerueRaj/w3kFyBySDXrIqf7Cix9wmMkX2c0jbXD/
         1qf33SdqqVbMZHL4X6E1EJZgr+t6fXxaB/iSRa8uMbkeNSjccRnSI3G7buFXkyB8o9QX
         FuYI81U4CMSL7DPJIhYTy5DbBSGYL8Dh24DzoZlahRgOeFmNAByOKckRbJgjUOxroBDB
         V2OxSIaJ3SjOqHU1IooCX1z0k6VZx7XHG09dREWcEf2COkDgQG5CuveaJibNMeaoeg+u
         z+ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634644; x=1798239444;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Eoq5MDJCgXlD+rLN2Z3YJUnB9y8gjCTa+o7FG3A8z2w=;
        b=T68j2zdNVmJLailxxpyAhybbdifZh6XC+s8YykdP4BfdvNkgebLK1tmE/qiDcad3MO
         kkvSFxWcSLx0GYFClMJYIRY4d3VxR0u/NZkwCHVnIpx9RTWW5pvnaeTKj3ltZNTXSlaO
         7WzarYJHO9d6gal2fHRlJLL5oFBVrxKAhYGJGh15/bCirSJlZTEWEeFLDDT0n9zoysql
         9rBPJ44NjLRY94ZXOUae1YsHtYcrcqpc7ZthgYekTaXnxqxNaaW86rOZfgtEaWunx0ka
         6KURPz8mU0H6jKk5eJjEkMFnGKw415qekOsujCh1j6MRjWwwx7V+Qk9XuX+ha7v67A2Y
         BBfg==
X-Forwarded-Encrypted: i=1; AL+hErFMZi40aK+lOc3wbuWnKse/znr6DBWgOOD3j2+Q1bZXvluV3LjNAArK+EAUMZMck+C16CzQsKtaeeV/0NCF@vger.kernel.org
X-Gm-Message-State: AB4q+uHqmfw9LCK9i+lLpF1aOYdDZpmxv+ewJ/d7z8rTimmAvBuZ6Ucy
	MdXDujOWlekJNQxk2sB0IPut1oxCCakF/YsMQOpr3+EreBEAJtX9pRM64rhDf5eN4uE=
X-Gm-Gg: AZFdTZfZV5KysrKBNVi5lus0PBvPFgQYH7MdofKK50v1MQ1/UMVC9PqlC+qZg8Cp0pl
	Z9x+s4dI3l/F0/aXULTYvq8jjZOgDDhgapuX62yx+SSe1z73tCswHeG+ESt3bMlu2mfraP4uz+n
	YLmEr7LtAWHRvYl1DK9/FKQTaYQJ4/51gSFcQj00b3+/kdhunU8efAhvm96ZJ4IOmz1hRJXgve/
	hhgWrIV0MO7YogAc8DntlU9HwWYNT2Iw4bIrv4fFLIjcJhSCeHIZYEeLzHQvVFzd31f1fLQFzom
	rZHuYvRftjxANKD1hT7gjn2MJH0COcVcIIJ0/UM2udKmCzDDxnmaQfAFa36MMeHItBHEyUUR4Os
	z6L6WNG6Xld4RrXydnarHhn2iGl6tBGHgEuxiTsWcSZItJ45S77w1cQcHIaAF4tIIItSXmC48Kz
	3EeG74v+4gy10a13ER8VgkFmmZesqJipYCYw9XdFiRPafUfDKGdwCVL0im/veMlBLRrJ7AqOg24
	nJBp1xKWa34szolJWcXSlKRtM+VOkcOqaQV6sFFxOiC9cKK9ZAJcOypls7IQiDGP1vNm3iuU8P1
	kism78Hx4g0VYVdp89mM4sgoDCRzrlsAfQWHYTR51zIvDgFl8wA3/ONYdfYIf9cfDbVz1ufUn21
	htL+PUfUWvq8JEKJGj+DpsFSjfdCmc37vbzbc21oNQQELAjdEp5llVvM+PwjUDSrlVGRbQgtwo5
	2Rr507sayYHGhzWngkvBE5sgMVObY935ZgzWM=
X-Received: by 2002:a05:690c:f09:b0:8b7:f009:2560 with SMTP id 00721157ae682-8b8e341f1b0mr564017b3.24.1797634644307;
        Fri, 18 Dec 2026 14:57:24 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4b80:f3c:6853:59f? ([2600:1700:6476:1430:4b80:f3c:6853:59f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e31eeb5bsm987337b3.41.2026.12.18.14.57.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:57:23 -0800 (PST)
Message-ID: <501e9e131eb8b3ddf2f6539f707d4b414b0dee3d.camel@dubeyko.com>
Subject: Re: [PATCH 0/2] hfs/hfsplus: update the index key after inserting
 the smallest key
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, Sergei Antonov <saproj@gmail.com>, Hin-Tak Leung
	 <htl10@users.sourceforge.net>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 14:57:22 -0800
In-Reply-To: <179746709772.4070357.12365738004690428673@skku.edu>
References: <cover.1797302738.git.kyuwon.cho@skku.edu>
	 <c031d8db2888a85b08e6f386c4d2f86aa63d882f.camel@dubeyko.com>
	 <179746709772.4070357.12365738004690428673@skku.edu>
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

On Thu, 2026-12-17 at 09:24 +0900, Kyuwon Cho wrote:
> Hi Slava,
>=20
> On Wed, 2026-12-16 at 15:48 -0800, Viacheslav Dubeyko wrote:
> > Could you please explain for every patch the simple use-case
> > (reproduction path) that can show what is going wrong? I am trying
> > to
> > follow to the long explanation but I still don't see the issue. If
> > you
> > can simply explain how the issue can be reproduced by a simple
> > command
> > sequence, then it will be much more clear.
>=20
> The sequences below need only coreutils, hfsprogs (mkfs.hfsplus,
> fsck.hfsplus) and, for the xattr case, attr. Run them as root in an
> empty directory. The volumes come from mkfs and see only ordinary
> writes; nothing is crafted.
>=20
> Patch 1 (hfsplus)
>=20
> Files B and C get 600 extents each, so the extents overflow tree has
> an
> index node above several leaves. After a remount, file A, created
> first
> and so with the smallest CNID, gets its first overflow extent record.
> That key sorts before every key in the tree, so it goes to the start
> of
> the first leaf, but the index key above that leaf is not updated, and
> later lookups of the record fail. The remount matters: the driver
> knows
> the parent of a leaf only after a lookup has gone through that leaf,
> and right after mount none has.
>=20
> =C2=A0 ap() { dd if=3D/dev/zero of=3D/mnt/hfs/$1 bs=3D64k count=3D1 oflag=
=3Dappend
> conv=3Dnotrunc status=3Dnone; }
> =C2=A0 truncate -s 256M hfsplus.img
> =C2=A0 mkfs.hfsplus hfsplus.img=C2=A0=C2=A0=C2=A0 # its data clump size i=
s 64k
> =C2=A0 mkdir -p /mnt/hfs
> =C2=A0 mount -t hfsplus -o loop hfsplus.img /mnt/hfs
> =C2=A0 touch /mnt/hfs/A
> =C2=A0 for i in $(seq 600); do ap B; ap C; done
> =C2=A0 umount /mnt/hfs
> =C2=A0 fsck.hfsplus -n -f hfsplus.img
> =C2=A0 mount -t hfsplus -o loop hfsplus.img /mnt/hfs
> =C2=A0 for i in $(seq 10); do ap A || echo "append $i to A failed"; ap C;
> done
> =C2=A0 umount /mnt/hfs
> =C2=A0 fsck.hfsplus -n -f hfsplus.img
> =C2=A0 mount -t hfsplus -o loop hfsplus.img /mnt/hfs
> =C2=A0 cat /mnt/hfs/A > /dev/null
> =C2=A0 umount /mnt/hfs

It is very, very, very complicated explanation. Nobody can follow to
this. I am sure that it should be availabe really simple reproduction
way. I cannot review the patch without understanding the use-case.
Please, please, please, prepare very simple explanation the issue
reproduction. What is the real driver of the issue? It looks like
you've found the issue by case and you don't understand the nature of
the issue.

Thanks,
Slava.

>=20
> The first fsck reports "The volume untitled appears to be OK".
> Appends
> 1-8 to A fit in its catalog record, append 9 adds the first overflow
> record, and append 10 has to find it. Without the patch:
>=20
> =C2=A0 dd: error writing '/mnt/hfs/A': No such file or directory
> =C2=A0 append 10 to A failed
> =C2=A0 ...
> =C2=A0 ** Checking extents overflow file.
> =C2=A0=C2=A0=C2=A0=C2=A0 Invalid index key
> =C2=A0 (3, 1)
> =C2=A0 ** The volume untitled was found corrupt and needs to be repaired.
> =C2=A0 cat: /mnt/hfs/A: Input/output error
>=20
> With the patch, all ten appends succeed, the second fsck reports the
> volume OK, and cat reads A.
>=20
> The attributes tree has the same problem. Here B gets 1000 xattrs,
> and
> after a remount A gets its first ones:
>=20
> =C2=A0 truncate -s 256M xattr.img
> =C2=A0 mkfs.hfsplus xattr.img
> =C2=A0 mkdir -p /mnt/hfs
> =C2=A0 mount -t hfsplus -o loop xattr.img /mnt/hfs
> =C2=A0 touch /mnt/hfs/A /mnt/hfs/B
> =C2=A0 for i in $(seq 1000); do setfattr -n user.b$i -v $i /mnt/hfs/B;
> done
> =C2=A0 umount /mnt/hfs
> =C2=A0 mount -t hfsplus -o loop xattr.img /mnt/hfs
> =C2=A0 for i in 1 2 3 4; do setfattr -n user.a$i -v $i /mnt/hfs/A; done
> =C2=A0 getfattr -d /mnt/hfs/A
> =C2=A0 umount /mnt/hfs
> =C2=A0 fsck.hfsplus -n -f xattr.img
>=20
> Without the patch, every setfattr returns 0 but getfattr prints
> nothing, and fsck reports:
>=20
> =C2=A0 ** Checking extended attributes file.
> =C2=A0=C2=A0=C2=A0=C2=A0 Keys out of order
> =C2=A0 (8, 1)
>=20
> With the patch, getfattr lists user.a1 to user.a4 and fsck reports
> the
> volume OK.
>=20
> Patch 2 (hfs)
>=20
> The same extents case on HFS. mkfs.hfsplus -h makes an HFS volume; on
> 64M its data clump size is 6k. An HFS catalog record holds 3 extents,
> so append 4 adds A's first overflow record and appends 5 and 6 fail.
>=20
> =C2=A0 ap() { dd if=3D/dev/zero of=3D/mnt/hfs/$1 bs=3D6k count=3D1 oflag=
=3Dappend
> conv=3Dnotrunc status=3Dnone; }
> =C2=A0 truncate -s 64M hfs.img
> =C2=A0 mkfs.hfsplus -h hfs.img
> =C2=A0 mkdir -p /mnt/hfs
> =C2=A0 mount -t hfs -o loop hfs.img /mnt/hfs
> =C2=A0 touch /mnt/hfs/A
> =C2=A0 for i in $(seq 200); do ap B; ap C; done
> =C2=A0 umount /mnt/hfs
> =C2=A0 fsck.hfsplus -n -f hfs.img
> =C2=A0 mount -t hfs -o loop hfs.img /mnt/hfs
> =C2=A0 for i in $(seq 6); do ap A || echo "append $i to A failed"; ap C;
> done
> =C2=A0 umount /mnt/hfs
> =C2=A0 fsck.hfsplus -n -f hfs.img
> =C2=A0 mount -t hfs -o loop hfs.img /mnt/hfs
> =C2=A0 cat /mnt/hfs/A > /dev/null
> =C2=A0 umount /mnt/hfs
>=20
> The first fsck reports the volume OK. Without the patch:
>=20
> =C2=A0 dd: error writing '/mnt/hfs/A': No such file or directory
> =C2=A0 append 5 to A failed
> =C2=A0 dd: error writing '/mnt/hfs/A': No such file or directory
> =C2=A0 append 6 to A failed
> =C2=A0 ...
> =C2=A0 ** Checking extents overflow file.
> =C2=A0=C2=A0=C2=A0=C2=A0 Invalid index key
> =C2=A0 (3, 1)
> =C2=A0 ** The volume untitled was found corrupt and needs to be repaired.
> =C2=A0 cat: /mnt/hfs/A: Input/output error
>=20
> With the patch, all six appends succeed, fsck reports the volume OK,
> and cat reads A.
>=20
> I ran these on the hfs for-next base of the series (6ff40fdfc7e4) and
> on
> mainline (741be8d29b7e) with the outputs above, and on for-next with
> the series applied, where all three are clean.
>=20
> Kyuwon
