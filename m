Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797298349;
	b=tFOkixeF+TD5JkO8T7UiAmoEdHpyjF+xJjY7uwcDxh4StaBxvwkwnTA2CSFJfBRFwOYR
	 mzpQxWbcdLTB/+HPDpBkhUppqU8YuSIDkiCrxm5imFGvD2WdtXzgze82VadSrwfbaRVXa
	 m6kOQI1Q6/Xt3Sm/tF8iA6kGiSJ0if/6gtrSYMFWIVDP6NuYHV4vv7hD+so8NehC57WJM
	 7Emgq/+8hM1ac0p7Tqm4geC6bZLJcqbxKw/3tWgrOPSSrFFTiByTObzZEDEZEFQzar01p
	 W19fGb+D5pALVAQa67ZDy8bRP8ap55Evf29GhytUJgHVOQAP0KwIuzudik7/+Lkr7/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
	b=M9G4DRixwxSYNt2+JcSGDeN+5pxP1DUcCWYq5EN2TXtGc+ZXe863otd4WejelQ6NFWbx
	 shb4teCSMRkv6epUvcsTVvT+YZCHDwXPedvXSFqhOxZHD/IgJP0TJNXQKQmIBjL519wHn
	 SZn9fVCOtTzbdhj0i8l67rnU8RUwtFm/xoWFYZ8YFVIHWKJ9np0bhBi3ffSHTqfWsMDrM
	 PrN9qymcd5RWZU8xGDolvhjWTzzH3TQp++fp0ce6dPyFs8WPT9unA2FdHihxZwGgo6xOI
	 UtNyK2ZZnxTadX6isY9yuqzn/75CKJHSk+akN0AjjJ1rHZOKUi1TdZMxnxhUhUNhxKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MfaHXfVR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE15606A331
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 01:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE15606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MfaHXfVR
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55df91cf1e0so166431cf.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 17:32:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797298348; cv=none;
        d=google.com; s=arc-20260327;
        b=RSZUOY10H4wdsEWxELAE5hYePZVc3v/1gypKbYctFQCLPVUrko0kD10dbUpJxY1QZ4
         J2ymvp3PbaQSyj5w8mJ/F18gIOgzwk5x0sM3kBnYjfHSdyK8PV+irUa2yHkNA9TFvEK6
         XkG7/Di0PkPS/9sxew7N3nSRXD3TSTQuGgtMeb57YBG4/DtodvCrXnp3DZxTH9SBkPqy
         x2Iv1WzG8cN4Eng8qBBTCUmQRN1W18SmUiKREujrYY+XCNSOwoG0brmaNR/lLIZ8V8SP
         RhxwAbx0gmY9SCWOX0ckRlqO3hXOiNX9uy13L+h65oRIfvlTq8qqS26KJiaEOTdCgsNR
         7XIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
        fh=BSlEQ6xcDOlPerN/DyXJNQlP/U97gf2usBd63lJuGB8=;
        b=oliMhUWUY4yR5CZj7+9l10hBccmyN+0sEpFX12FlEB4PAiCO4rEZ3axzacm1jw8Q9N
         4vMASqfdxOLs4Ba32kLk6Cye3HESYMRruNHGzm4X676+4r+PE3tiAPpVn+9ul/6X67J5
         1CyJ3y2sBBYeScZyB1qOBZ0+Jw+DxlC4kvElXgqbZ51JL8xb19bfXlnibbPIhKXbh+GJ
         HNauR2WlURR2I4SZ8Qdkt6Dzvw+j70u70wG8+oTcRbXDpSADJORbbu11kZuqDW/MAbCD
         rhiAghmdMX/xo6KOtttk+4S1eV+CEjYZuh0qn5CdUPb2x3NPo5DoCqmQSzqs2aX5lwx2
         X40A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797298348; x=1797903148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
        b=MfaHXfVRHF6VfYVSOrgWHRqhMuNsT8K33xWN+XaLmGuvDJxfuxPu7Iq27D3KtmoKXi
         yVawx2AZba2m3qc5NYFBKuDYrPwNK6DYP3/gRJpH23D11MdRd8qWbH0qAjMsRCXhiyZT
         GhM5xwZvQvzrJVEtzqOihCGRSPfKhXKSNAf3eYjIAZBLkrv7nvA2nylsJdaWm/qhCXCn
         TW/pH5egQKgN8Lw6e/QPueLfUYWPbVz+VBepka8MiQ8Tzx1r5d2+xvBSc3ldMatvmrjr
         iA8m3fE2J5f2xI25UeQeAp5V/ZkRB9HBsYSGpUHTGT9Nvk1qt7O/sIpyd33u2bDFKzIB
         Xkdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298348; x=1797903148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
        b=tKjv88eHPLxHkiTOxzEhHhezwpGlUoW/NOweb/RlyULyNQ879oWZ3+DfzjMpn+blSd
         dR/v4yqOdLJR89tYAWPQ6luFDGEHInJ62UB48rao6hyxYDcuiBDgvojDq4PV2iEDglEj
         j/5tF3h3bIqvf+EMf3jR9OTP7DIgxSUbWox53INkCmCD+btiadWTEpbo4wg7zxX0wumx
         7Qy+noqLWZAnq+pYT7YlcZs4N449byGZw6m/5nnEDlYki9h7q37Fb2RfZMaVHgdvgT5+
         o+58rKUgdKETDjSE4SxtwHa83fhFAuXN+j0EQg5B/Jyw8EwVzDNzNUvRhcnajmmNh643
         etTg==
X-Forwarded-Encrypted: i=1; AL+hErGGDWOmqf7KZ1Q+GYUTsobQ6RzQcnKIKTTAdjYOrK20AU47lz5QE43/OA75NSgLEFxS7rx4bSCaRTGTlEiF@vger.kernel.org
X-Gm-Message-State: APuU4Z9TDK1IYuugi3f+0jmJarroXYpuqdAhLQnf5AAEyj/BoY8+bjJE
	ORBre9YaZbRslLZLZVDZGXY8LRsLYuNtp8/wUfVC0B8d5Z5w91xzyy9pGaP8MsPJ11XlZWlCZV2
	AaES9DPPpBSF1+cq1lWzKTzfobr2iUiqLqGaMIf+j
X-Gm-Gg: AZFdTZdAHord+09RKhKj317Lod1RXw0RTiahfcbyA6YWzmB75qAveRbNBwfboQDrmlA
	W/xpsW9qdaCIYYU/Bw6lRDyBxgQ6+Q4R2MnKGt3NO478WmaEXSrE5VcfMK0gqF0se3mWuS+CZzV
	rkp8SCxni4ARBzNCiYWpIoR56V17KKk9qYgsd257nkDFtTcpvD4t8hQu1uJnPbpZYTaXf844c5L
	kcgWFhicjFpjf5Hnsz2Uu6rsFAoRreqTwnx4qNhAgM4SwZTF3XVAgiEqJ+RXhEM/qUTTwViGFtI
	yqr/67jScqb+0aUfn6n5gKKvgy7Uk8IkzFZiteomLf351I64t1nrLGYiUDwaNEf/vExQGfiWXsa
	lsU1+HFok52y/eRXsBC3yh+5V7G0ABEWvu1pYri15uDuLOukfkYizA+2UTGMTnrVaAsC8k+MsZe
	Ob8YqbkttJnV6tnufH
X-Received: by 2002:a05:622a:4c0b:b0:532:eff8:3491 with SMTP id
 d75a77b69052e-5602f38dba3mr5045531cf.14.1797298347137; Mon, 14 Dec 2026
 17:32:27 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayAFbiq0ReugLA_F@sirena.org.uk> <20261215004057.765865-1-sashal@kernel.org>
In-Reply-To: <20261215004057.765865-1-sashal@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Mon, 14 Dec 2026 17:32:16 -0800
X-Gm-Features: Aa3M54owWwUY_H20yRnPXcBhqUKqum_F4-CONu37fFIs7mlnCjK3v3tf27owHtE
Message-ID: <CAJuCfpGthqDB0XFtzsAXKKC8TOu+x0tpXX_qv6BLSEG=9JB-tw@mail.gmail.com>
Subject: Re: linux-next: manual merge of the fs-next tree with the mm tree
To: Sasha Levin <sashal@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Christian Brauner <brauner@kernel.org>, David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Abhishek Bapat <abhishekbapat@google.com>, Hao Ge <hao.ge@linux.dev>, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:41=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> On Mon, Dec 14, 2026 at 03:04:14PM +0000, Mark Brown wrote:
> > + static const struct proc_ioctl_arg allocinfo_ioctl_args[] =3D {
> > +     PROC_IOCTL_IOC(ALLOCINFO_IOC_CONTENT_ID),
> > +     PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_AT),
> > +     PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_NEXT),
> > + };
>
> ALLOCINFO_IOC_TOGGLE_TRACE needs to be in this table as well, the
> tracing test in tools/testing/selftests/alloc_tag still fails on
> next-20261214 without it. I sent a patch for this yesterday, it applies
> to today's tree as is:
>
> https://lore.kernel.org/all/20261213184407.1714862-1-sashal@kernel.org/

Thanks for the fixes, folks. From a quick look the code is correct but
I'll do some testing to confirm.

One point of confusion to clarify: Mark's email says that the
conflicting patch is 9614a3959d6a7 ("mm/show_mem: avoid unsafe locking
when reporting allocation profiling"). I don't think that patch is
involved in this coflict, instead I think it's the "alloc_tag:
Introduce IOCTLs to toggle allocation tracepoints". Please correct me
if I missed something.

>
> --
> Thanks,
> Sasha
