Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798312242;
	b=lm3EO2O3SjHap9sA7wfczfocY09yq/dzcu5liYpF8XH4hyUq+gOAdcdvfn4Ws8RMQVTL
	 Q8HbSOR10vtOzk2ZAktbeW8E5f119KUu+TPbgY9ulTBtJJVXQ4RFeM62B6X4CFZGJtgq9
	 y7hdiJwK4HPOSTV3BskvsFrt06hOFr+etRMjnHpv8F6qsDkZiwQjocTUOMIF+vew4/Y+Y
	 EXW/w+KCz0TOfYfcwA9v96/ln5CD4pDfZBD9K5nfDwHFRo2sodtC3uJWwnYUi4PyMi5nh
	 FhmWR7dQCP63S5xIHdbnypmm+khAdX2yafoZw2v0nVfuQuRRIS23XAu2OwyEFNWow6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NtM2YX1GhyLMO6Q2eGfyhTVP6Ex/b3eVxgmpEETUJ8o=;
	b=YSNWGT4xmAnzuWwzKhi2t7872b1gu27lt2oljxM7en010GPtE+nbUg9GjezIz0TWRcnz
	 NW6KUUIWutXiBxb1cYDh3DealzF/QwgxSvfm2Za0p4GMrQqsIrSw02zuBnWDUQR7b3D+C
	 GYo2r0tqjUfeaChbKz5tmJOSJk4sNd8z978iuMtpfdNEtmnQke4Xi4kCfEU38DNpEcUu/
	 jKrCXAb+9vaAjBTVw7KdWgEFkRxkEVEgAHDkH1Txx6vKugRce51JlaMZ3xKJSDFfTF4z4
	 sHyN9bqr8YyedGSNr7ffc/maHDC6nT4VydpsC/liz978hsYEvNmnwUWkbcwcrQrOZKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NlplQgKj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06540606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 19:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06540606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NlplQgKj
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bb5afa736so418849eec.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 11:10:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798312241; cv=none;
        d=google.com; s=arc-20260327;
        b=poreTH+EKTfOpx0ZmCenlM6SsuDYaWtPEZoh6AhTwgiBDMd73v8bFAkHHCCwlL/OKD
         ZDlXSnFiMIivmyIz06shWa5gcEkYfM6bAwmr3bf7zO+3+S9OdX36YmkYpEhXJeDLndmL
         pTxKVeFTleBAdsxL4HWLUIvOToTtwkGog6TUCAA63F7u3+ymlAvitQeli+iXbhbkLXK5
         M6qvlaXP2yoiUZCePC8vOH95Xd+ZGT1o+wT3bk8T5yPInDWL1t0ib1Ar7YiTgzlJ8SX5
         S9Xrw/noa8mFSatSWmDhLTDGuARaUYNKosBvYFdAChsqkmjs9ynH3tNPVZ/nQYpurAt3
         XG9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NtM2YX1GhyLMO6Q2eGfyhTVP6Ex/b3eVxgmpEETUJ8o=;
        fh=3GX2+GQgSWBAFE/YFTSpfAClV0/qvI+CdSYr7jOxjCc=;
        b=ow3Rfk9bPuXGlFAesGi5O+x59cao/Ta/AOMgJto23qeduq50h3C37v0+/VzLWdS76M
         +8TpVJhZDXp09UUGotOmrIhlRk8wJO+EPzzGJwiXnrZbM9CcdZx1rr5YrIYNkBDmQ0oN
         eVAfg6vHykD0Obe86WfW4iX05RUG+Gj64ivzwBtaR8Cs+9dT4dl9aR2QClC2v4Aj2SFe
         1ZiSHBrbq3tSHNSy1D1VCGIRMxPeiMOY7rNghWKPY9ks42woBFKzjSIhxp62S1EfvrMR
         y0e6v9OyeaqFkCyj8mz4pxd7bve3h//gqY1Yrsxq1p1mCqSUSXyrlBACK9IZb0ZA9WQ/
         NgfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312241; x=1798917041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NtM2YX1GhyLMO6Q2eGfyhTVP6Ex/b3eVxgmpEETUJ8o=;
        b=NlplQgKjx/zv/V+4s01gaPVzYQCT5ssZD4HjnBqAqVqBvuGYCzb7fclCz12OLdFKGY
         Hd069YuhUHoIGyqzHzY56GJqhZSaA+jZ3E8bzs9NZ5Z0xvuXYdgtwCiOCFLfGbgsVvnN
         IXK7gXs4yfNjjIg2NQVlGrbeognf7w1MxOhjJUDioOmiLSXYnaX+4dRtQvrd0ziMZRaH
         afMtNg928RCRW2m8Rdcw8eRk7nLYxOb4BnX//cG1zzhHpdgqfRomk0vmNiUZTT4eXWLm
         l+wfyWfEm+iOVxm7pYSsh6KeNWxTLrRn8dldYPPeEs1Qk5XIhmySvn6koUNqmHj0XEEy
         tXMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312241; x=1798917041;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NtM2YX1GhyLMO6Q2eGfyhTVP6Ex/b3eVxgmpEETUJ8o=;
        b=I536MAhTMgISajpZMkw4JqhRyq/eskP0nYdVqKYwVgLD/TqhAFv7KrZz/ypWGkJMhM
         Re+RKgLI6J9xGyg/RBH5k8RNCSsy0BwztoassROcGwYuYOo2sEt2ZAjdUbbFRfHP9JYC
         QrQjEeqTJBh+JTPPalGP4X6DWXg76R31UfD9zYuzqUepoy1fY9b/fH22ONmQtQ1eWzXv
         czA8irqy2UM/ggsTUfCCTNohcO4IXaTP/SjNVC+gmCb3wKYyEPkJfbnwuogJr3Y/mahw
         oNb2T6qL/TIhPWFtqlInIwJ1MMKFXnbfQstajFz3LYUtayshpOkp4eg01lo2vW8bN8fL
         RPAw==
X-Forwarded-Encrypted: i=1; AL+hErH2bo38Xma1u89OHILXIw5B5btFxPOETRkwDC893SkqAfG1qXlmgIcVD0sXfksLVKb/Csr4Tb5nb6XECNGS@vger.kernel.org
X-Gm-Message-State: AB4q+uFh4Go7Dz4+IsihXYlpzcblnXmenwf25bgEApxGmoRJkWoPr4m8
	3gFGwsfpJl3BBrNf9CE9/AxNDmUHdG4hyPWAPwWqhlnTasp2ynFTs/16onm3mSu3AHErqPyzScs
	vtL77jYu9JN5QSsbG768gB0/tZacHW5Y=
X-Gm-Gg: AZFdTZfymAh3ewebgSUcBf51tCM9XxG/xC5D8pHik2i7k7azMI7Y6DtzcxjxA9e5FIv
	tvht41jP4sYGHZIVsXTO3emU3CseFAPRUMwxDfXTGHOHfSR9yFV9MMRol9gfDAwX1JoEieNT6E9
	bHJCE3AFBJj9b6jSLYiwZuaw/L/aBJgPF7/IbHq6nX+8DkFmuwjF0I5LrNnBlOTBRf0Kq3UoW6t
	9qzqNgvaLC+bQJYMf4401WyN7/nA+n78jq52gLr+xgl/LyayrjR8jqD8U1sNEyhGdAYX6aFNYj5
	0iNJBr2WMYsjLy1WUin8HgtQCDzPrXBAQVY5MTiRqBIU6NmEiKw7Jhc+cNM0vHQqJ1g2DxEF+zg
	jDksywwqH3fiw4C0VCgtjfFki2b9ZsqJx2s6RNO4l2oRez85RDzIE3u2iljiRabzNAsX7m0ZYMo
	CN9LA=
X-Received: by 2002:a05:7023:c9d9:10b0:1c6:e976:edb0 with SMTP id
 a92af1059eb24-1c9b590f6f7mr20580481c88.2.1798312240966; Sat, 26 Dec 2026
 11:10:40 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219193754.16095-1-pohaotw@gmail.com> <nk3xpntfxuiwihzpcegyc63bpbcsq4occzpbtwop2wa6dlevmw@lpbc4w7erpgr>
In-Reply-To: <nk3xpntfxuiwihzpcegyc63bpbcsq4occzpbtwop2wa6dlevmw@lpbc4w7erpgr>
From: Po-Hao Su <pohaotw@gmail.com>
Date: Sun, 27 Dec 2026 03:10:04 +0800
X-Gm-Features: Aa3M54ogYJmBuyfao2vn5Nv0M1XRx84Ns563UzrVc5C2a9caXdtBg6qpbXhhp7o
Message-ID: <CAD5U=y-6u3OXGVR91GMkS-ap2WhyDhhEMSJuzuSpMBvLxaSzrg@mail.gmail.com>
Subject: Re: [PATCH] fs: queue delayed_fput_work on system_dfl_wq
To: Jan Kara <jack@suse.cz>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:42=E2=80=AFPM Jan Kara <jack@suse.cz> wrote:
> Hum, I'm somewhat surprised. How did so many files accumulate in
> delayed_fput_list? The list + work item is mostly a fallback for kthreads
> so I'm surprised it gets used so heavily. Do you have any explanation?

I traced it with bpftrace during 30s of normal desktop use (GNOME Wayland +
browser on Intel i915). Almost all entries come from i915's GEM free worker
kthread:

  queue_delayed_work_on+5
  fput+109
  shmem_release+62
  __i915_gem_free_object+83
  __i915_gem_free_objects.isra.0+106
  __i915_gem_free_work+37

It doesn't actually need hundreds of files: batch sizes in delayed_fput()
were only 1-31 files (411 files total in 30s), but each file is an unlinked
"i915" shmem buffer whose backing pages aren't freed until the final
__fput() -> shmem_evict_inode(). Individual __fput() calls took 1-8 ms of
CPU time each (20 calls >=3D 1 ms in that 30s window, max 4-8 ms), so freei=
ng
a burst of ~5-15 larger GEM buffers crosses 10 ms without sleeping.

Since delayed_fput_list is global and acts as the fallback for kthread/irq
fput() callers, does moving delayed_fput_work to system_dfl_wq (with an
updated commit message) still make sense to you, or do you think i915
should be handling this differently instead?
