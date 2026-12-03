Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288490;
	b=kb0n0haEyjZrFDnhjJlGAIeS4ipO3Ww5dhGlWGKdr32AKMU1eEtbiunRdyvnMcze53ed
	 AuAUn5dCY4kvZ9TLbKqbH4AhXv2ZC5ccgpypvKdmfTViO0UtugUKKqzlOpAGV5fxAATEQ
	 m3XUL4YxUGZWfie6+28BzA1o/N6F1DJih1jHWa/NlNzenXO+TONY8r/xKkElKtdCOEQaB
	 KREnnvM3TtqSw/Y/MygwtJ/Y7q7XtKEh5XCY3EoK8slPNuBOXiJFDGyoDSVDt8E8bS47C
	 SHAMI1CqHaoFllBuFBnYmdvCa2gY+1I3zb/UksSkSPju5LK77djUJOK1xMOVsprHDmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288490;
	h=DMARC-Filter:DKIM-Signature:References:Content-Type:Date:Message-Id:
	 Subject:From:Mime-Version:X-Lms-Return-Path:Content-Transfer-Encoding:
	 To:Cc:In-Reply-To;
	bh=jHNaRfx2KqPjprSixL7usIB24AAk68IXbBmBak9Bar0=;
	b=5aXS2fgLUbrACUxsKf1G81yRpRjla4KpXSuTsH17QjVUXi46AEttkLbwDx3ueXrBGX0n
	 cASTHv2UraWW3H3e3zEDBNqMiJn7nRtRJOj+Ab1UiFdknyhuzN7F34V0voURZYZF/qrjN
	 mtoZooVhcI3kx1VHLEIbju9t4CLbuR1BFekYYUfVenBTl410/5gHMNXdb6XY7bNqfTFxt
	 3DMhVayuZkSNAl72j5p6qlTChswNaiibGWcMnhbp33iAYyqoQTkddwcDqDKIAt6NMvQNp
	 dTi7IkwrPyY5gt+nYyYmAwEkNBsA+bsKEKOSPAS/Gcgz0KYezY+A80kfk/bDuLehTHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=H3WM1BeM;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2A1606A322
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 09:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA2A1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=H3WM1BeM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796288486; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=jHNaRfx2KqPjprSixL7usIB24AAk68IXbBmBak9Bar0=;
 b=H3WM1BeM87fPgyktdd4O9IASsUcpDmShwY8Lf/9tD2j03enhAhQHEcLO8KeGMbXI0wcVXG
 mpM77S+JvGF+PTbXkhKQPGHYUBxesEVmUKwKmj7xWysuHz6QOqFpOrLjNQa6XFV94PoeUK
 nl05zQUIANUrQ1bQGPyfiUppBY480ZvRMrBx0pSDJZRiRhBNqM0vqiuMmXd9PxHOh7MP4n
 hkUIaehxTyYQX+1G3vDLn1mS3/QY3R2+aP2UU80xSBZzUyoPXntiLPG94UTMAHiP0i9Don
 v7SMh06P3C61zmrB2ZFUuh31xyX2W5fvgo/Bxp3mxmzHV9NWCvJWpWwnqFT+Hw==
References: <20261202121922.1633960-1-changfengnan@bytedance.com>
	<20261202165105.GA7048@lst.de>
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 17:01:04 +0800
Message-Id: <d9210bcdf73fbe1ac8b6ec132865609a3ed68688.3db8bddc.2255.44f8.b2a6.62152dc8c860@bytedance.com>
Subject: Re: [PATCH v2] iomap: only poll direct I/O that is a single bio
From: "changfengnan" <changfengnan@bytedance.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+16b112fd4+162b58+vger.kernel.org+changfengnan@bytedance.com>
Content-Transfer-Encoding: quoted-printable
To: "Christoph Hellwig" <hch@lst.de>
Cc: "Christian Brauner" <brauner@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>, "Darrick J . Wong" <djwong@kernel.org>, 
	"Ming Lei" <ming.lei@redhat.com>, "Jens Axboe" <axboe@kernel.dk>, 
	"John Garry" <john.garry@linux.dev>, <linux-xfs@vger.kernel.org>, 
	<linux-fsdevel@vger.kernel.org>, <linux-ext4@vger.kernel.org>
In-Reply-To: <20261202165105.GA7048@lst.de>


> From: "Christoph Hellwig"<hch@lst.de>
> Date:=C2=A0 Thu, Dec 3, 2026, 00:51
> Subject:=C2=A0 Re: [PATCH v2] iomap: only poll direct I/O that is a singl=
e bio
> To: "Fengnan Chang"<changfengnan@bytedance.com>
> Cc: "Christian Brauner"<brauner@kernel.org>, "Christoph Hellwig"<hch@lst.=
de>, "Darrick J . Wong"<djwong@kernel.org>, "Ming Lei"<ming.lei@redhat.com>=
, "Jens Axboe"<axboe@kernel.dk>, "John Garry"<john.garry@linux.dev>, <linux=
-xfs@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>, <linux-ext4@vger.ke=
rnel.org>
> On Wed, Dec 02, 2026 at 12:19:22PM +0000, Fengnan Chang wrote:
> > @@ -729,6 +733,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter =
*iter,
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dio->error =3D 0;
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dio->flags =3D dio_flags & (IOMAP_DIO=
_FSBLOCK_ALIGNED | IOMAP_DIO_BOUNCE);
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dio->done_before =3D done_before;
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0dio->wait_for_completion =3D wait_for_comp=
letion;
>=C2=A0
> This double assignment to dio->wait_for_completion is a bit confusing.
> What about killing the local wait_for_completion variable in
> __iomap_dio_rw to clean this up a bit? =C2=A0We can also do this as an
> incremental patch.

I will do this as an incremental patch. a little busy now.
Thanks.

>=C2=A0
> Otherwise looks good:
>=C2=A0
> Reviewed-by: Christoph Hellwig <hch@lst.de>
>=C2=A0
