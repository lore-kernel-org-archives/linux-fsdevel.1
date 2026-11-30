Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.54.11.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001790;
	b=aB+hEKlHLUJEiTCeoMYD5cl12Cr27odXkMQ5+fkKrxTxKXqJJ1A4Qay19lOaTkXTXTXX
	 9zcsQDuNQLaSFgUVunRn81rwFRg7+3FpXU78z1PcFWHsmYJqomQei+FL0JbIkZ60CILmO
	 ZTyJwvwfkkj+NVzkedhsTsg07pm2snBUtviZS/Aj2D3RodBxuRf2VUr0uhOxFhVJjvpMp
	 mvRnFPQB+H0dvU5xjVInNjQL1yP9WaHj1MeIAh1fw7tAF4iMvTBup9jIbEzaLChE8ksDJ
	 MHRblPzk4gLnYpoVqvGaq17ixuxBQjuKxx3aCIjxEVBuYZvxk11lwNh9ciyKD5oS6IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001790;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=z/4UgIdJmpe/iPq2psrPfR6+VDEdfQ6iKMOo+pZBsG4=;
	b=TiUv98/RI74sigz5D2T7aHYG+/9zy59AuVlGPE+9Ai4+ufv6odBwmLRDoBIm+OJUn6oT
	 sWYuGebChbzUJOG+Kf7N0qCFs7KorQpjuQB1zROeId7C0cGvEeRsZ4PWWQ/fFfkiEuS5i
	 A2555lKhif1XGxgT0OfgJ/ol/jK6rRf2kEVddt9Uw8PyJYA4fwssCeLrZaSf1PPdJcYZU
	 xAg4uCZShlpPeoIu3EVjreOKWPnx297yilVUWjQE/ZNOnTAyHpOmrg2jNsSyb4irZlY7L
	 5e5QipX3gtZVYvcVoFtMQRk2KtiiOt4S616vzEsJmUF9+eym1N/z2mHOkeKwGrIBf8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inf.ufrgs.br;
	spf=pass smtp.mailfrom=inf.ufrgs.br;
	dkim=pass header.d=inf.ufrgs.br header.i=@inf.ufrgs.br header.a=rsa-sha256 header.s=dkim2026 header.b=EFTIl98V;
	arc=none smtp.remote-ip=143.54.11.23
Received: from smtp.inf.ufrgs.br (smtp.inf.ufrgs.br [143.54.11.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2197B606A31C;
	Mon, 30 Nov 2026 01:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2197B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inf.ufrgs.br
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inf.ufrgs.br
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=inf.ufrgs.br header.i=@inf.ufrgs.br header.a=rsa-sha256 header.s=dkim2026 header.b=EFTIl98V
Received: from DESKTOP-PJTTJ93.localdomain (unknown [189.6.233.4])
	by smtp.inf.ufrgs.br (Postfix) with ESMTPSA id DCC5212030F;
	Sun, 29 Nov 2026 22:23:05 -0300 (-03)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inf.ufrgs.br;
	s=dkim2026; t=1796001785;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=z/4UgIdJmpe/iPq2psrPfR6+VDEdfQ6iKMOo+pZBsG4=;
	b=EFTIl98Vg036Eshoa4OkDmAFhdsf+yPUH1ws0fhs3UrgY2hAIPcKiMAV1mBTAPxFE5vo8L
	eEQiy8ZMh8U1ItyRj3Hf3Z+U7V5AWDpDygdodE339/LNVaB+58juCVeRBJw3lxjCk3yHJx
	gRF3/Dl2bK4uhGhdegc+PhQb+oAFv0b1j0NvwmxkbAotaqo+9dUDhCr5k3B3ouRKfKXJym
	HZXuipfT4pHrPvCeKQkp1Io5rcGmnjIpDmGe/TKyrIYNPLiShiXl4or78tALNnxhat28lL
	2mjE9VpSJCq5xa5XcS8lGfZ/JIbxpoaABx7/rmcbT/bsddc0Airvj3k+aq1erQ==
Date: Sun, 29 Nov 2026 22:23:01 -0300
From: Matheus Alves de Almeida <matheus.aalmeida@inf.ufrgs.br>
To: Christoph Hellwig <hch@lst.de>
Cc: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-fsdevel@vger.kernel.org, brauner@kernel.org, djwong@kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 5/8] fat: drop ->write_begin() and ->write_end()
 usage from fat_cont_expand()
Message-ID: <awzOql0FgHrGAORe@DESKTOP-PJTTJ93.localdomain>
References: <20261118020150.1023865-1-matheus.aalmeida@inf.ufrgs.br>
 <20261118020150.1023865-6-matheus.aalmeida@inf.ufrgs.br>
 <20261120183142.GB2339@lst.de>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120183142.GB2339@lst.de>

On Fri, Nov 20, 2026 at 07:31:42PM +0100, Christoph Hellwig wrote:
>On Tue, Nov 17, 2026 at 11:01:45PM -0300, Matheus Alves de Almeida wrote:
>> +	while (pos < new_size) {
>> +		index = pos >> PAGE_SHIFT;
>> +
>> +		folio = __filemap_get_folio(mapping, index, FGP_LOCK | FGP_CREAT,
>> +					    mapping_gfp_mask(mapping));
>
>This code would benefit a lot from moving the per-folio logic into
>a helper.

That's true, thanks.

>And given that all of the code until marking the folio dirty
>is entirely generic, can we have it in common code?  Did this get copied
>from somewhere else or are there other obvious users that can share the
>code?
>

I didn't copy it from anywhere and I couldn't find another filesystem
doing the same thing. I could make this generic if desired, although it
would be limited to fat only for now.

Thanks,
Matheus
