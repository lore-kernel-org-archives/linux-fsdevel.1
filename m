Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435186;
	b=qpVygnCnkoXCusNMjdaKHypuwujDe6GZkEQyIPLUGoI1XebdDagRhuw9m/s8McKjv9gX
	 nY12RIrOFLxE+sl90RELlTN0sQjrWDoMs5OlvlsenTJt9atvPizec6+drDTFQ2WdonAhb
	 srAxVAQ80nVS4kYdSwCIHP1u4LgI0q8u1+0t603vBO5XcEc5ZAeV5LsIx7o7o/+4QQpvE
	 bOuCD1Wg3HazAUQETl4t0ZnqzI7WUjrVfv2oubS3DJraK6tWvYOTXuS0LwJBiWfcIQikh
	 /0vCOQmsbRPNmFoK3NUmqYI8LNfRgSBb74qQ1nqKshDnJHNdIIirvqGvn1Is4B5Sz0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435186;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=Xt+ejS38XU63vWKePNvSxP7bvohAmU+x7Xisfxp9WlY=;
	b=hAPpJSBUr+L5Wu6EIQGRVjT63r4M3duGdADcGMwMk7EEQKutg4COEeSPdY/57mxy30/3
	 49s6pkbzIQl+RcJ0Kv1iFAE2BK7G/Q5NgxceU2KP2kFvjQbLLI1Aa3ofBky+YA7ASBz2v
	 1O557X6yTFXm/TBeNXHYUMtN4WNT9exJTy1f/uTFzkw00zs907PA2OTfhvR7lKRC+RUO+
	 uLm3txiYliGQL87w0yrmYzpj5dZ/x/5NxCdDGAtpD/gagDvfQ0JJW/CcMGLAXPu22z9P3
	 zuZR/q0AkXBoDJKhS+E0mm1uS9UOL0hrailZIqyivnLhTQ0O/EYnoD2O11gb44Cs2vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=PF+hHKJ4;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="ZcHz8/k5";
	arc=none smtp.remote-ip=125.209.209.51
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F05B606A322
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 01:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F05B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=PF+hHKJ4;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=ZcHz8/k5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435176;
	bh=Xt+ejS38XU63vWKePNvSxP7bvohAmU+x7Xisfxp9WlY=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=PF+hHKJ4/3lizgOie/rbsC8WN2SxLIeJ9em9mN5lSwWqG4r22a75EDH7wZgvqgxBk
	 cENGyBZwZ+ml7Qe3f4TJjKsqW2dfmdf9kcWMZORyUD+Szt8kKogIRMCA9z6nH6cFQ3
	 Q49mPcYymY7Dk8iDHE1EmnciN+vtMIyv8NRvoXZt4OpDPce8E38F4CHqjl18jJSg4P
	 vW4eqE0fW8LhCLfCYGTylIAGHt9z+ZL0MHjEvyQrqMpjzVxDYJ79scb8sbEqxggxVp
	 yaLxLdCBMdxTPxTaA8b79TF9kh/aKzhhPslXTG27VctkDXj6Xe/fnUJstpYkJrMrJ5
	 GFuvvBSzwRnPw==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id j2j0TJFGRsaFsiavZ8Fu5w
  for <linux-fsdevel@vger.kernel.org>;
  Sat, 05 Dec 2026 01:46:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435176; bh=Xt+ejS38XU63vWKePNvSxP7bvohAmU+x7Xisfxp9WlY=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=ZcHz8/k53jYdSImVA+5FdaVj6Ic0yvcP45kdIm0LCWo96lVq0Gc54quyuDZH276B5
	 iXNgKn+xVnKGMLsMnO01rNJ+Ondd9oq/+O8pGL52HMYR9zBxsP4tizjZEtTVFhQILV
	 sRZmnTTEWKLcmSN8OX+d7BgSt46DAyem6IEWKZ01cFOXWyifUjOAExdA+UsuWFe26z
	 hkszKMxi9RE00aRatODaKTX1AKqDDvw9kf8JYZGoPLtVt+lEGvPG1x5QRQBOFpkW+k
	 XfjYlp98JkfD+WtUY8AtfST5akgeF6sLkoWJHfxMDBi0hNfiaanr+dKZKniKMZ8eZY
	 PGmJSvOYd6RrQ==
X-Session-ID: JBlgtzLiTmSFzwzcBrQU1w
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 10:46:16 +0900
X-Works-Smtp-Source: sdnmFAMlFqJZ+HmrFqbZ+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id JBlgtzLiTmSFzwzcBrQU1w
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:46:16 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Yangtao Li <frank.li@vivo.com>, Ozgun Kultekin <ozgunkultekin@gmail.com>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2] hfsplus: validate attribute key name length on every read path
In-Reply-To: <2f67d1c3f7fa60161366a4d52cdd6b3eca9a90d8.camel@dubeyko.com>
References: <179636379461.1106205.12507366887678809732@skku.edu>
 <2f67d1c3f7fa60161366a4d52cdd6b3eca9a90d8.camel@dubeyko.com>
Message-ID: <179643157800.1720719.12188333346797756271@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 03:15:59PM -0800, Viacheslav Dubeyko wrote:
> I think hfs_bnode_read_key() should return an error (-EIO) for an
> invalid key, and hfs_brec_insert() and hfs_brec_update_parent() should
> propagate it.

Agreed. The exact v1 reproducer was clean in three runs on the v2 KASAN
kernel. My node-split test used valid keys, however, so it did not exercise a
corrupt first record after a split. I will add that case before v3.

In v3 I will make hfs_bnode_read_key() return an error, derive the offset from
the record index, and propagate -EIO through insertion and parent updates. I
will also remove the duplicate attribute-tree check from the validation
helper.
