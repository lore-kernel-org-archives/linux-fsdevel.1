Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798873970;
	b=KCvgACFV+lInSOuQxmpDLS3nMaC8Rt7VZdba+8HZfxS5DRvhy+N9tUqmwhHvVsUwAp9o
	 T+5gK91bnRiuFShE5dfA87Pr7Kp1ldd9r4jaLSDr+Kehg4YBHxPCjUYyAidHR+PzU4F9h
	 70/0bNA6C7N68aBXRkCggTQ1qZjaTwOvGlx9JurMAroo/9jnM4lj1+r1ZLAOf+s4AhL59
	 eFhzPKP/eulS4YsM5/FR8VRnoIhpQlDH0hoLEK/dqxp0XcYE96Gjk4pIUTb5ICMqcZxhM
	 1yLVlPSYbyqUYALMcHkkZSy68n5WDpJW+8RMDoozBtrUuTB/U/QbOHaPAIrIXZK0Vhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vzxoUuty/o5Z6SzCNSsn82WN8iFDP+LuIioYAERpZjg=;
	b=pz12p2ofQpNgZ+9qlhRaWs8R3pXm+nm7AxlI3/yB0c7BAlLU05xENar73U0Ix7K4iH5t
	 JU2H20Y/b2ttwVQwMPvN4N7S5vkg4dwgqcoApSWf4yXdrLZF6kfkrxy6MGVtgYXjfPJ47
	 ZEoIfgf6v/VIW2vcK0ymbG49sRShke9D8F2vvLbYaSigFig0PzxEytVmutj/eheghj9EN
	 RP6o0kaukbTz/zBZqgjh977mpjHbfFnVoWLFhtvJtE+aE0z9SppvoZhZxJB9MI3jRiew3
	 8GML34iHUgjz+/aFd19lvWFb0qQXnQ/dBcbMbwHYbVADM2dnSczm6YROBCI0R2HMAeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZpHLMm2y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5A5606A683
	for <linux-fsdevel@vger.kernel.org>; Sat,  2 Jan 2027 07:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE5A5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZpHLMm2y
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-5848dfa446cso5209087b6e.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 23:12:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798873969; cv=none;
        d=google.com; s=arc-20260327;
        b=DO8w07u/s/XFC8d1W6JAJpqnh3YpSabe/TjGgqiyVtEMt36K898SB/gxlx6eptqYHP
         ZVRGWY8UX2LQ3Np8enwhhnqgSBs4fhwU2KjtOFXDfdg+//fww/mH7vy259XizLtDfL27
         haqiYzo7mGTD5d/x4esjBpTC2HW/zHk7vOQiQNDTJprAOGUDDj/RrRKlp8P4ZwzxXGZD
         bPNEtVjxTXRzm6k7jBUzXBGMRjQCSMQkPdZY5L1ZCn9ku+FDaTDdAB7pEMswNoxHiaPp
         HNqRrqIVyC9AdZAT3ClyigEkftyh4R/1iImtm3n4leU+VCpvR5aly1fy/ifaJuvrX1/D
         7qnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vzxoUuty/o5Z6SzCNSsn82WN8iFDP+LuIioYAERpZjg=;
        fh=h25RoADZ4QfHIHlk1RCEJ/L5IE1Lk8FBb+xl6SUCM+Y=;
        b=W4DOwEzdz+a2xQoq8NaRl5iXCvtRi7MMYeiAHjTV/YNcu7GulgRrEQqWxFYBX7DJWh
         yo5LP2XOOj9YAR99TpL+Diw3/KKpiG0hglwM3Y1Aa7MeGjx1gkzVQjuEnF0a3jrzXBzk
         6jh9uPz+NjBVZp41pLB3OehXfPD65j6InAqwDw4LsdL4QZDdtpYH7AVvRJwogc5+RJfG
         8g8h+k/67iFoTh0mKRVUzSEZTcl9mMTAEJq4E2K3pE3KeEB6z9QrsDlVz2smrBbecpO4
         hROoqqLq4yxGEo4zSTC+ELstoJZ2NbHYZZ5wuVNG1pwWmu+cSqU9OpJVIqhcQAjlczX5
         +i2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873969; x=1799478769; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vzxoUuty/o5Z6SzCNSsn82WN8iFDP+LuIioYAERpZjg=;
        b=ZpHLMm2ykrjbfUHB584TW2vOaXmqwEif3H+v/pRTyXHDvkLCrfOBKBYbifGzWI6psf
         2OY8EE0s+nTS9NCJyvRdyC5Z9i6b0SoT0swszonj+NuTcuZdrpH3PuC+zBpMrIMtDpRu
         xzZfLBrho+TRi4Wy750pfuEjn4VhAV+UGDyDGSHb6859LgbYX3dA272bPXAvLfXDg2xj
         KfPo29Hm8waBgKYtJWip7zmMe102cFE7xDX6ZlbFTSATVrvR26cu40Sd0nDiZaupg6vK
         zylTHQc4ZqiF1g0l+UUyz5vda0bMEZKaqGieYKbUUB2lW+QJBED4nrO68Psws66HRKi4
         fEQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873969; x=1799478769;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vzxoUuty/o5Z6SzCNSsn82WN8iFDP+LuIioYAERpZjg=;
        b=ub6geYew8c8t7FVrr/dUgruMgHP5fdmrhM8mbMP7cZLa4CnuzmGY5Qmez7AUfReA8u
         P6AtuIcJwH6i6aNvX4XAqqB7xLNnjmFMhRNRNsAQbyaaVFARLO7DpE0KygXiBM1GyzDo
         okb1Wo1pmOMVg2FsmXgevNLAJUxP4JjXAHPxil5gkSrRh5EjDRMcDfThfCEiyaaUj/3q
         +WTyvARe6Z8O4zquP2qs7V46LQm6qx1Lzt7dVZ9rWol6BDIgRJPAonzr7G6CEEHJMzEj
         ow0Q2l1HM9OQBBJF9qrbRDJuaS182KLuQn0ER8eMvdvXr6jEKaU8dxhujRV8pMgDFmiK
         LGzA==
X-Forwarded-Encrypted: i=1; AL+hErHo8YQnryUGVgv0kZO7Jj22YuTcrcHLrxJ2BlbQluyBOZFPw34zHiJwOI/CNU81QcDSZJZJXzwiWw3zFxYv@vger.kernel.org
X-Gm-Message-State: AB4q+uGV2Qmfp+yQrmSzRZ71jg+9SBe5wBZ2QorKMZpueo3couzomy67
	NrHOrRXh5H57/PYa7WbwJ543EhZV++x4Zekv/LaApIW+R6xnfIo0iZQbqEdaZEvzVGeBf+HAhAJ
	6zPA184j7mxwQNwEFyBARvw9Mn+pKZtE=
X-Gm-Gg: AZFdTZcKht889ncQwf8zzLAWT4aZ5q+ET7v4va8P8JInzv2/yRtDhiAZjF4yXv3/mya
	vSQFAITHfq28k9gMv0+2mwwC3KEs50twzPk9uOdkAKq9zveXk0jL6YR+81fEV7o0Z25AXmVgNCt
	mfYvqQs744vmMU0SEHc7TIUq5visBi973qTTeZ+leU8Ihh751ukTMoa54AFiunsqWkSIJ7SEY8c
	hdfk/QT777wAXxAnOFsRP0WITzVpGY2K5Afy4uK93+o9B07pXiPW8iHFl3qYlLRX6W6if+Rn7SW
	U67qo5oC7g76yyTKajSH9l7c+Te8Uf74VUoIEzr8mhr0eWW5cDxVTecYgIR3KR+mTC6Uq8URnIT
	TVNbEDwuVN+1ej7LBvUw+B1ZVdd1WuPEX/guA2CdNTC3ztucd1A3iwNDV
X-Received: by 2002:a05:6809:212:20b0:58c:f2e0:7351 with SMTP id
 5614622812f47-58cf2e07463mr14977012b6e.45.1798873968625; Fri, 01 Jan 2027
 23:12:48 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270102052739.343755-1-ejsusalla@gmail.com>
In-Reply-To: <20270102052739.343755-1-ejsusalla@gmail.com>
From: Eddie Susalla <ejsusalla@gmail.com>
Date: Sat, 2 Jan 2027 02:12:37 -0500
X-Gm-Features: Aa3M54rgK8QmIhYh0Xbqf3koMcmnXvAhdD7RiFzNo8C-Jfl4SgiLc3vJVyJ1GDI
Message-ID: <CALavJQEp45ste58kO133uiGTwzF4TNWqSJr7fQT6M4DMgBgCJw@mail.gmail.com>
Subject: Re: [PATCH 0/3] xfs: protect direct-I/O mappings during CoW
To: cem@kernel.org, brauner@kernel.org
Cc: linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sashiko found valid issues in this series. I'm working on a v2 that
attempts to address them, so please hold off on reviewing v1.

Sorry for the noise.

Thanks,
Eddie

On Sat, Jan 2, 2027 at 12:28=E2=80=AFAM Eddie Susalla <ejsusalla@gmail.com>=
 wrote:
>
> Hi Carlos and Christian,
>
> XFS CoW completion can retire an extent while older direct I/O still
> uses its physical mapping. If those blocks are freed and reused, the I/O
> can read or overwrite data belonging to another file. IOLOCK_SHARED does
> not prevent that remap. This series keeps the mapping valid from before
> lookup until submission and all data bios have finished.
>
> New iomap methods let XFS take and release a mapping reference around
> that interval. Before remapping an extent or cancelling written CoW
> extents, XFS excludes new mapping users and waits for existing users to
> finish. The wait happens before transaction reservation or ILOCK
> acquisition. The reference is released before filesystem completion
> work, so a direct I/O does not wait for its own CoW completion.
>
> Because CoW writeback waits for that reference, direct I/O must not hold
> it while faulting in user pages, acquiring mmap_lock, or locking
> destination folios. Iomap pins the user buffer and dirties read
> destinations before taking the reference, then accesses those pages
> through a bvec iterator. It also disables polling for protected
> requests, so data completion does not depend on the submitter polling.
>
> The pinned vectors are checked against the device alignment requirements
> before each non-bounced bio. Bios stop at incompatible P2PDMA page
> boundaries, allowing a request to continue in another bio. Hole reads
> and bounced writes retain their existing buffer-alignment behavior.
>
> Patch 1 adds a separate bioset for direct-I/O ioends. Patch 2 adds the
> iomap methods and buffer handling. Patch 3 adds the XFS references and
> drain, and releases write-integrity resources before metadata
> completion.
>
> This applies to direct I/O on reflink-enabled mounts, other than DAX.
> Pages stay pinned for the whole request, polling is disabled, small
> reads lose the simple path, and CoW completion waits for direct I/O
> across the inode. These costs need consideration, particularly on fast
> storage. If part of a user buffer is inaccessible, the request returns
> EFAULT before transferring data. Other filesystems and XFS mounts
> without reflink keep their existing paths.
>
> This series covers direct I/O only. It does not change buffered reads.
>
> The base is 4282ca8931bb8199f569bb2bb46752b22b6b31f4. The XFS patch uses
> Fixes: 43caeb187deb ("xfs: move mappings from cow fork to data fork
> after copy-write"), which source history identifies as the origin of the
> retirement path. The first two patches are prerequisites.
>
> The final debug and non-debug builds completed with W=3D1 and no compiler
> warnings. Fresh tests passed for delayed-device mapping lifetime,
> ordinary and IOPOLL io_uring, normal and registered buffers, page-fault
> and mmap races, invalid buffers, short I/O, and requests up to 300 MiB.
> Pin-accounting checks refresh the per-CPU counters before comparing
> them.
>
> The non-debug RAM-disk tests check every vector, including malformed
> later vectors. The debug DIF/DIX suite passed all nine cases, with a
> clean filesystem check. generic/143, generic/362, generic/463,
> generic/647, generic/708, and generic/729 passed with ordinary writes on
> the non-debug build and stable writes on the debug build.
>
> Testing used x86-64 QEMU guests. Additional review tested P2PDMA with
> mixed RAM and controller-memory buffers, and device atomic writes, on
> emulated NVMe. Those tests exercised REQ_NOMERGE and full-length
> REQ_ATOMIC bios. Real P2PDMA or atomic-write hardware, low-memory
> exhaustion, other architectures, and the full fstests suite were not
> tested.
>
> I checked current mainline, XFS for-next, linux-next, public archives,
> and CVE records for an existing report or fix. I found no matching
> public record as of 2027-01-02. The detailed report and reproducer will
> be sent privately.
>
> AI tools assisted with the discovery, code, and testing. Please let me
> know if this is already tracked or if you need anything else to
> investigate it.
>
> Thanks,
> Eddie Susalla
>
> ---
>  fs/iomap/direct-io.c  | 224 ++++++++++++++++++++++++++++++++++++++++++++=
++++--
>  fs/iomap/ioend.c      |  12 ++-
>  fs/xfs/xfs_file.c     |  75 +++++++++++++++--
>  fs/xfs/xfs_inode.h    |  62 ++++++++++++++
>  fs/xfs/xfs_ioend.c    |   8 ++
>  fs/xfs/xfs_reflink.c  |  28 ++++++-
>  fs/xfs/xfs_super.c    |   2 +
>  include/linux/iomap.h |  24 ++++++
>  8 files changed, 423 insertions(+), 12 deletions(-)
>
> base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
