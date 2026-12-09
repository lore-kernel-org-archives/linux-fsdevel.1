Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854832;
	b=YYAmwuJNzr0E3KQGBoeLMF6FV4Bs29br3iZojponSjbkLFB4Tm1+PjzeiUX7tBHbZnC7
	 jq22wwpoEO0UvrTDb9WzeUB/d9cti0gM35MUeZphjQ0hmMU7NCVxVHEE4J9m6kKlq946R
	 Atv7tkNY64+JuXnVtJsF5rQ5JfgdFt1LisuCgspMIZ5p39et+Z8wbzLEo7Nevu2D+mK23
	 2HFldYs02X4QvitjbjE5CkyT+nMta+xsvOsZCk5OClD1VU4zWs0oa6vooM4xWuQZ/f7WU
	 VeAAc9u0UCSiF84YcKb5vCNiik9G2UFP1eok0+FYaIF4q5gBsuLEDhXnFEvZgiiEAPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=0jqh4DqoC0dQPIF1djXnpuzgcxF/e4VZWW3Ne7hKiCs=;
	b=hgULOqVPuAMgC86oFRjD44g8CPcUhL10toTp4aXX322hS9Hb6mqy0EfMf6AnZxNLUSwp
	 sPZUsOdS7BTwXhs9l8tP7IhORBwBsxDqQcGu7+4zjJj/Zwr/yhIF+K+YHEmK8IjpIHw5q
	 fprNkhulZKItsI/kr8K/WjuUHGnIWybkToXEQ84aSzsum/fMxzJDn435bFpx4BWwvbrjl
	 AZ+04dDK9hDxUQE2YIgzXkg5SgAVsqXyfZDd7mtENHcAz8vknMqWqBejA+Y4iKm/o8PrM
	 eZyBKCFfuDYLe/TZE6TrAql61+RRtK3oXV3DPlHtCocfK6tksPqeuo8QTXp2B3AFIzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W9wAYRog;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCF4606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 22:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CCF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W9wAYRog
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4cd576f2aso10516757b3.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 14:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796854831; x=1797459631; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0jqh4DqoC0dQPIF1djXnpuzgcxF/e4VZWW3Ne7hKiCs=;
        b=W9wAYRog1gAaySnB4qmrAm4h7t1WVxBeKZWdwAmf8Dnsq2iXQzNvR3k95xrCZv61iN
         gxIuR/iQJZ8oeJAvYB/rb6/PN/OyNtirIlHU4SFfTCRINVIlEs9agEhHHiv9DGFPtA/q
         MOfCsLycy1AxJDuXadbYUeDf3/v7R2HxuP3dfTEh53qdT/wj+FcaUmUhKHLWVlyNjfoE
         LfkiJJohFVKknW4Qzajp796GTy0nmb/pOucS911SGsX1BT2Xx816scwF+Pptz+7rJCNb
         xQLGLGMqGLYCwEReIlxo1VazSPVJQjL3vdjTs40hMM2R31Ba1cYKxL6GgVHRsvdyq6Ov
         64Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854831; x=1797459631;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0jqh4DqoC0dQPIF1djXnpuzgcxF/e4VZWW3Ne7hKiCs=;
        b=g3GT8ccK9IAbWrb22W0N6YZc9nqHXF/VD38ut6hmYzmM/6IPYe2iVU2JlqyMwX2ePe
         gceSLX8I50EEmFVeXyv4LWTRtc8lRstnjggSrKJYzs6oxGTRx/F8iccK6eF3ko0a45Ka
         cHNASn83JHe9ZWEHFS4y87o+j7e481uwyasX0ML0G55ZDvWrSbPKUsdfQ5U8NtOvig6r
         vPMclkaSJS3XQ0RoyYtVZ6OLJIyCed9a0FVtRKTZfpswLDxpeDZExs2bOiNPNq8rYt6+
         J24KN/shCN9OmU9FadGTA84IOVJFLfER4+elWAA3eB5MaYSz5HcZXiTGBbwAYcgb+vlA
         VOhQ==
X-Forwarded-Encrypted: i=1; AL+hErFXT2mTSyVIv4UfiPJwSASmsEMDwhGwrGPX9LXNdnmaUnoenFNMng0V3scowTWVh/wc89+6scGcnIiZDotT@vger.kernel.org
X-Gm-Message-State: APuU4Z/fkR7zczHG2eXF14SOtahYBpJJfu1rMJDbPu8lHNt4XT/xGWAr
	GAA2zgybW7TucaWXF5RscSamsI+NDrMrX+RIKThuu+T/MWrtxxTOVAtITqzkkzddBI4=
X-Gm-Gg: AZFdTZfhgxd0hh/hwLzzZNIYuM5uhrweAB5SYi7qpPUr1J6bERWJB2xPIFDWgmj6QY8
	E9zQfK8GSRhGKZsw7++EaKQtmMR098mIY2Xd0bLhFDPz+dkZCmI35xfeJlGdd2FZCrX4JP6Aakq
	ZUnvwh1nqFVgymHdFksWdGkhE70HvllC7htcy2w7Xwm5hD79pKsRcLuEqFMUU/I0qXrv0e5VDj+
	yT4x+x5XwxkzDgsYs8G8luEyBINNqYAOocHrXio8mw2x6Mj+ke2jV4+icBJmU5ic26Oc4H3R070
	ErerZXlO628GDOFFZMcCRP6zO8frl8w1jcHOm9PTenD+be0CRkzRP/lmo8dR1kx+nPQJQCHCOUl
	0zJ82K4nxfENVs1mfhnxMNsH4KfUcmaTYJ9GwT1qAMHDxiwsOVeCxAqAJQUWVc6ur1dX7a5mUug
	U5r0mPOZl7dy2tXb29BKbZbqenvhSQ2cErhGyVeKSXQezkBMuY/2WmAD1Ne9ga4+Vm+Z9rwLSOu
	umpk2GHC/KfYZgs6tY4jnxxz6ZLbeIqkw6AusdD71JRuNCb3ly5htTFaf4yKJTCnqYg3uuqS/M6
	eVvMwYw+KhR/0m4yG/ovGFEVIFhTz3GiKnnKVQv3PZ4FIWyAStlKWJMbMnrtx7jeXpp8gPZag7p
	FP+HPp27upuzSwG//KH7hmEyTARZR2PKdpE5vQJ+XsEQ6MMcSzdeNIUMLbZNEdnHXIQVFU45EtD
	EHLapy+CmQX88UN8sbhA8=
X-Received: by 2002:a05:690c:a58d:b0:8b3:7782:6772 with SMTP id 00721157ae682-8b735adfd87mr15872027b3.49.1796854831125;
        Wed, 09 Dec 2026 14:20:31 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:3544:b650:7a70:a7a8? ([2600:1700:6476:1430:3544:b650:7a70:a7a8])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366bad39sm16217897b3.27.2026.12.09.14.20.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:20:30 -0800 (PST)
Message-ID: <1d53f6634ae38435a80e25ec21af68bfdec96d84.camel@dubeyko.com>
Subject: Re: [PATCH v3] hfsplus: validate attribute key name length on every
 read path
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li	
 <frank.li@vivo.com>, Ozgun Kultekin <ozgunkultekin@gmail.com>, Andrew
 Morton	 <akpm@linux-foundation.org>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:20:29 -0800
In-Reply-To: <179676206879.3973704.14730123037880798430@skku.edu>
References: <179653694340.214440.16243261264542319861@skku.edu>
	 <3dd1fbdbc94f4a1b41629565295ceec68e616186.camel@dubeyko.com>
	 <179672376861.1719019.11774890849217871285@skku.edu>
	 <1d63ec72330ca8a4b18769c4350fac5fffde87d7.camel@dubeyko.com>
	 <179676206879.3973704.14730123037880798430@skku.edu>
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

On Wed, 2026-12-09 at 05:34 +0900, Kyuwon Cho wrote:
> On Tue, 2026-12-08 at 12:08 -0800, Viacheslav Dubeyko wrote:
> > I cannot reproduce these failures; they pass on my side:
> >=20
> > =C2=A0 generic/128 generic/131 generic/338 generic/394 generic/441
> > =C2=A0 generic/484 generic/554
> >=20
> > and these are not run on my side, because my test devices don't
> > support FITRIM:
> >=20
> > =C2=A0 generic/260 generic/288
> >=20
> > The failures I can't reproduce are probably caused by differences
> > in
> > the test environment, not by the kernel.
>=20
> Yes, they came from my test VM, not the kernel.
> The VM lacked a few things the tests need:
>=20
> - /dev/fd did not exist, so tests using process substitution failed:
> =C2=A0 generic/554, and generic/260 and generic/288 before they reached
> the
> =C2=A0 FITRIM check.
> - The loopback interface was down, so the generic/131 client could
> not
> =C2=A0 reach its server.
> - Without udev, the dm-error device nodes were not created
> =C2=A0 (generic/338, generic/441, generic/484).
> - The fsgqa users had no home directories, so su printed a warning
> =C2=A0 into the generic/128 output.
> - The 2G test device was too small for generic/394, whose ftruncate
> =C2=A0 failed with ENOSPC.
>=20
> With these fixed and 8G devices, all seven pass and generic/260 and
> generic/288 are not run, with and without the patch.
>=20
> > Could you share for them:
> >=20
> > - the xfstests version (git commit);
>=20
> for-next at 71641219 ("generic: check that RWF_DONTCACHE I/O drops
> its
> folios"), plus three local xfs-only tests.
>=20
> > - your local.config and the type of TEST_DEV/SCRATCH_DEV (loop,
> > =C2=A0 virtio, real disk);
>=20
> =C2=A0 export FSTYP=3Dhfsplus
> =C2=A0 export TEST_DEV=3D/dev/vdb
> =C2=A0 export TEST_DIR=3D/mnt/test
> =C2=A0 export SCRATCH_DEV=3D/dev/vdc
> =C2=A0 export SCRATCH_MNT=3D/mnt/scratch
>=20
> Both devices are raw-image virtio disks in a QEMU VM, 2G in the first
> run and 8G now.
>=20
> > - whether the fsgqa and 123456-fsgqa users exist on the test system
> > =C2=A0 (generic/128 and other tests need them)?
>=20
> They existed, but without home directories.
>=20
> > Also, generic/563 (in the quick group) fails on my side but isn't
> > in
> > your list: cgroup writeback doesn't charge the writes ("write has
> > value of 0"). Is it marked as "not run" for you?
>=20
> Yes, it was not run because cgroup2 was not mounted in the VM.
>=20
> With the fixed VM, I reran the quick group on HFS for-next with
> Ozgun's
> v5 series, with and without v4. Both kernels fail the same five
> tests,
> the ones you listed:
>=20
> =C2=A0 generic/091 generic/263 generic/563 generic/740 generic/760
>=20
> generic/563 fails with "write has value of 0", as on your side.
>=20
>=20

Sounds good that we are on the same page now. :)

Thanks,
Slava.
