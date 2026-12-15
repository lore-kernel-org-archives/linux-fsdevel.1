Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332590;
	b=XWJ0mRAp8G/5Y0Pz2fayaqIhRx1orYtI/IDrynFqhfkZZhwjWyWWjzXgnw6tGuQahBsQ
	 xy6U2qTAuhyoDiedW5SmbAse56HjNK53otVMdbOHqjHYRWFpkoDY8uHeOK2UCCZsxst7Q
	 /WdTerGZNiYbJxIWeZNVkVRIese9b28XPp9lzoZw3vfvzQdYTd8cmuSTI1qwvHYsFjyKp
	 GR1Om050YsVqV+ZBT0E79EsKhzHZCwjLCWSanLl4M3EXSWhkccH+X9iX/F38rms747M+3
	 8nRXhTmzbBcCwko+BEGyIQp5X/6RQERCr0VVNu3cAhMXbAn4UXUfOtb4fPauulUCE6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
	b=ipn/6BkWsHvV7MESbczIspRy4OFlZqYVGtmN22yVgee+L7I9vwJRCaW54OH4pESRosjk
	 iSSB45KghQ+ajO+IVE18iXB7SBYuNfgifpUXML9gtWnRFBiwynRfZtA7dXuw7UH6pfuL1
	 KZAv0fMld4TWCGDYZ2s/1pkue/lAJ862ZbHx8/exHarPXEPMhi44uT25YFfQQBIgU0APQ
	 wndK/iHb9TmMLyMpjHtS3trXT334OYKZ9eJoQxFH7d3/uvgE/Fbd401t2Ddpgyu6qJD/U
	 d4mfCdnIjW4Wrhm/KsdrycTZNEXSZYsSltil3EwXr/khGjCaE8HLQwyUnsGZPl8+4Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOKU0wIF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6C6606A326
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 11:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6C6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOKU0wIF
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c50f9f5082so32772e87.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 03:03:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332588; cv=none;
        d=google.com; s=arc-20260327;
        b=ADeGLNvcajWG5rYvuzr+wqp37L90QB0VIzVxSeUipaoQsX01PhOiMsLEdzDxw7cQCx
         rF4ELcecqVd2qi3MteguA2R9OA6OcPjQGC+Mh2F8NoGOu8DBN23Bn4NlU29kkD124HBF
         Qg65Oe0qYOEYzjGPhe4soy3amlhX67zgo4yvp9t9DGPlr7wFs25hoRDdvfr0ZiWWRaus
         0TPGGzRjnB9aoMHkjS2pTHAitE7TCcMRh3+o+hGHgLhTiQG/IoyiMOHJFSkOOgJBQnM5
         x2gSPJSi+oWyVVyUnTiJee3pUYZWJji/puxCw4kcCgYq3QouHJ7stor8yhTZ542zvKjL
         xWdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
        fh=a/vsK7eRiEXZwGO+1HKcPKPfDaVLT9CwgXfCsNFkj0g=;
        b=CfDg7O/q6s99vpL1BFqSGmAb+CPGgUnETH4gD+iZUdlHDNh+nNc494S6DJ3BmSYoWa
         Z0qFhbxJbRXgGPXl6KXoX9q7wbYiSUhzn4Hre610hnJSUguaFg/zqZWsNK4ssHf29Hhi
         r4kMBIj6/vH+27l+7r+vM9a14VNUrHlFsvormkv0jb2iQI9K8J8QFc+QkIurcOO34DAu
         ukFRUgK7CTRCTyhrH35UCGLEpISN0Syu4cTBD5+xVow/jhuYLaiZGGTsOKklqLNaV9Z1
         42Dm3msneXW/netTbP0YYxSQ8jBNozRPIm2j76ycdDeGm4fzeXcv+5Np/YGJ5Zn4kCcg
         +xnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332588; x=1797937388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
        b=hOKU0wIFX1faNeaL9+yQJgPYnl00blM/cxm7W7qrRoXGkgXOBWpza+aYVbufaG/NZ0
         jJQ+aFVbgNCm/yw2VmHGOugzLA2nFqYLYhAsfDcYSD5Ie9G20Yti5Mb0JUb2UEWbTH5X
         nOFMoc49URzeXd9xm+vtxuZNYhkNlZK27Lj4QvqXAa77yUL7YlRKqRiuOx+BNPtHw3TE
         0G/Z+O3zo/kmGD2+5Ej8Tzt77OR+e3aL+q0fy/dvC+73hWaHQjTGWfQSFm1nab7SHYeI
         zYK50rwZdznWQ0yHLAa/QX6S/SIcAIW06qemJ4PSO8+kMXM++4leT/A3KlZclmr75xK0
         TMrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332588; x=1797937388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
        b=H9m3RFt0NJA3c/dnXNMCwI6IJ8JbczfmGfHNBHbONLG09bLM5RC49U+Vmt9kyYKMUP
         N4Vzhrmy0gDuJodUxM9k2pPnxVJvo4h/LPZDxxwJsCe8GAufZonBGon5z0ZPnGvQJEOV
         DJ0ZXHMnjfUP/qE6eI7SgxuzrzrNQITLlpmg/c+05JDGNYYg+PiXN0eMGcCBiBoyg8Pw
         nkSdvqbvd5tV75Io4U6SG22PYVYRnTDAuEnvG+OWxsEWRWkPYw2HvKY0saw3A5eyHc5v
         Gap6OlFIc5qYjk2U3DcNIQLaSocQ6nNFvVWN7ApOYVaVH8h5V7EvlLXPQG1op+K6cSST
         JZ8w==
X-Forwarded-Encrypted: i=1; AL+hErHbQRtFpZsvx6p86ZzdjtDe1MS2sbbgLhCyZVacyBG3xf8yeadyi4DaQh3/qyG1T2ie+hzjN5qLXgtab1Yu@vger.kernel.org
X-Gm-Message-State: AB4q+uFqNhVqDKXCXfCiKjFkp4k8wh2H3ZQ4KN6p+nPPqIgJvr+ODE1d
	TICXlVP+GmtOfnrF2lkBmocbxyMhAguKhQUBujIo2UT7D3a8tiK92m+hV+Vzf9jeRLYkJ+ZAdWY
	nmE58PMQ+mo59x6ZPFwltVKB3TuDmK0o=
X-Gm-Gg: AZFdTZd9VWxjWOFwzTuPmiD0K15YjqZ1qGjqQasTPR/VHYlbj+LddZDX/9QOEcY6cC7
	Hng9DCyJBuFufgh6ZUaH2bK+OQ+njT7j0PANB562T4BcfClwpWd3sua8+Kr2InYRXUSoLK40ouT
	tucPWpdp9fBRtadDiO/0tNjM3/36X6UKsBpoZCXyTEAW2qeP05sMIyqZ7DNqAANb6u/MkezL2w+
	eUpV7/D0lhg7EssGvQHSDW4jqf0cK3jWNZJDIkiAbEoQBFHRf1+86yiQiByDKpnVgMAFZXz1PAo
	zyFHNuE7ztplPHKKjAIHJf60znIP0eTDCeXJFomRsUoB5CtVTdSJEHWCVCqVTFWcwUwuiro3fi1
	YD6KmRQY9OuCHW5MPDiMcVfwTMAkegrSjBRXkK1fcergA6hoLqs756RN3+ME96POJyxzvKe571w
	xrPVuVxVZ0lz2iCvEJEJX050BrV5ycBrVlkYsujNVsbas0vCHeMEQsLwuYrCdejomnBTNE23hfN
	/nRaujzS3RJcSvdcnYLsh4o7rfI78jNWPRqW8+WOhBUvcHrYtjnDZDj0B4RvTQh12Jp5Tfp
X-Received: by 2002:a05:6512:33cf:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c53f0681c7mr741004e87.2.1797332587407; Tue, 15 Dec 2026
 03:03:07 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112185748.8877-1-da.gomez@kernel.org>
In-Reply-To: <20261112185748.8877-1-da.gomez@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 12:02:54 +0100
X-Gm-Features: Aa3M54p91cuFJCKdRicSGXRWBPhGbXfTxItnC5SQpKqQBEHjSbjvitupSgvIOcw
Message-ID: <CANiq72=ZEva_UN6-1Yoi50i-g4=Db2Tfdwj3d3zWoTqHbH-v5w@mail.gmail.com>
Subject: Re: [GIT PULL] Rust XArray for v7.5
To: Daniel Gomez <da.gomez@kernel.org>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Julia Lawall <Julia.Lawall@inria.fr>, 
	Corinn Tiffany <corinn.tiffany@inria.fr>, "Liam R. Howlett" <liam@infradead.org>, 
	Philipp Stanner <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Samsung GOST <gost.dev@samsung.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 12, 2026 at 7:58=E2=80=AFPM Daniel Gomez <da.gomez@kernel.org> =
wrote:
>
> Hi Matthew,
>
> As mentioned in [1], this replaces the earlier v7.4 PULL, which missed
> the merge window. This PR is rebased onto v7.4-rc2 (no changes), for the
> next merge window (v7.5). It has been in linux-next since next-20261102.
>
> Could you let me know by v7.4-rc5 whether you can pick it up?
>
> [1] https://lore.kernel.org/all/20261030101626.0-da.gomez@kernel.org/
>
> Thanks
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/da.gomez/linux.git tags/r=
xarray-v7.5
>
> for you to fetch changes up to 29f1617aa1dbd0803736403cd63c4965873fa621:
>
>   rust: rxarray: add rust xarray support (2026-11-12 10:14:36 +0100)

Merged into `rust-next` -- thanks!

Cheers,
Miguel
