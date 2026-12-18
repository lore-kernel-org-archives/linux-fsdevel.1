Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.92.8.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602519;
	b=n/igt3+LsE2xKwzOEpJ0e67wym++lEFICTIlIzoekQynMXC9g1x+k5pEJE9vhEE8Zf6M
	 yZ/ICEOFZR6j856CT8Af6Ds/VYm/00HwDNfDcNOHVyj9CVppO0qknSymPXRdCNqUVaSkZ
	 OnmLQdLL8ixEu3s4fyXZOANXFGgA5flthsJcRaot/tSRspe2uSD5jSqFInqs+LEPJlUoF
	 5cvsR1C2z+S6/RuwOxkHv8yj+Kv3iAiPZ3VSXk5SlnxWvp0eIMvGADmArM9HJTM6FSbmv
	 FxGAB2RLbGBk0TcXS4yJ3puDLbDLu0zDpEExIYEihyFrL12hxGHw5RNsPzyKYJ187QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602519;
	h=DMARC-Filter:DKIM-Signature:Received:References:In-Reply-To:
	 Message-ID:List-Unsubscribe-Post:From:To:Subject:List-Unsubscribe:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=6oh81a8chpAuygpGMA4iY6crcx8sVmTb2oEgNFaSCM8=;
	b=Fosm8SF7ybFJC7kxMzq4lab+DdNMoV/BEeIoWnFpJg7/yHBsbgHS3ST1QQEAPnFhCXf1
	 xQQXSZHwMfp+mm9gRf7PniKm79EG0BVFFPE1uoo1vMfVkPvW38cFKKXoZf0vBrUT4/Iul
	 Qwxl99PlDXCpa34VqHr7KcQSPmxho7fq5W0BXlzZPcHUCeSyBYlpzLP3M/fBg2fweelWU
	 F/iP/pnOyvAQQIhdK5YzsMQquWWTWLwI5LLCm6ERTC+LH/6kUbV4yc/ML4D2E19rwfQtM
	 n/elT5vPzs9E/6/cu5qDnJ2iV32y1Qrk374CcO2yiuCQeiJ9ZhhS4BUd9lyQhczWcsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=planestimations.com;
	spf=pass smtp.mailfrom=planestimations.com;
	dkim=pass header.d=planestimations.com header.i=@planestimations.com header.a=rsa-sha256 header.s=202505 header.b=MrFPynor;
	arc=none smtp.remote-ip=45.92.8.66
Received: from mail.planestimations.com (mail.planestimations.com [45.92.8.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D58606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 14:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D58606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=planestimations.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=planestimations.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=planestimations.com header.i=@planestimations.com header.a=rsa-sha256 header.s=202505 header.b=MrFPynor
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=planestimations.com;
	s=202505; t=1797599859;
	bh=6oh81a8chpAuygpGMA4iY6crcx8sVmTb2oEgNFaSCM8=;
	h=References:In-Reply-To:From:To:Subject:List-Unsubscribe:Date:
	 From;
	b=MrFPynorbYuD6an5P1JLSqb0UeGvvVN8E4gWke5Tdvlx6NOLCoEkEduFOXhtpJ5JG
	 6tg3jyjEvyG/Julm2DI7lh+nXhSYS/k84QJ/UHWJ2DCxFylsknMWoAgAMmrm/rHGAg
	 MzH/Jr7rAs+90wgjfyhAdvGVP8SAyS29lGXwwq76HqiviPgC+5Wy+hJZ5xkgWZLFDA
	 NqN35pPVDjtsMCwlfbsSUbCo/nGBaOOgRpv5WetBJEVONTdNSN3EugORUYBc6qOKVh
	 Qn0ScKKqrHzYn2REm8Z0dD1Es+AjyLdSI/eQZ1K9WyWjcpOyMTkIKT96thFKOh/Pr+
	 tRwgRGCJxz2aQ==
Received: from [127.0.0.1] (ec2-100-63-204-120.compute-1.amazonaws.com [100.63.204.120])
	by mail.planestimations.com (Postfix) with ESMTPSA id 04B35501ADA
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:38 +0100 (CET)
References: <c25d4d3c-49d9-4c82-b40b-81a11361ecdc@planestimations.com>
 <91deb3c3-0802-4075-9a08-6674c825464f@planestimations.com>
In-Reply-To: <c25d4d3c-49d9-4c82-b40b-81a11361ecdc@planestimations.com>
Message-ID: <1e60f497-5b83-4212-846d-a294586afde3@planestimations.com>
List-Unsubscribe-Post: List-Unsubscribe=One-Click
From: Jane Wells <janew@planestimations.com>
To: linux-fsdevel@vger.kernel.org
Subject: Precise CSI Cost Takeoffs for Your Builds
Content-Transfer-Encoding: quoted-printable
Date: Fri, 18 Dec 2026 13:17:38 +0000
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hey there,

I wanted to show a quick example of our project breakdown.

We recently completed a comprehensive CSI takeoff covering full =
construction package with structured cost breakdowns.

If you'd like, I can send over a similar sample tailored to your work scope=
.

Should I send that?

Thanks,

Jane Wells | Sales Representative
Plan Estimating

Click Here to Unsubscribe

On Wed, 21 Oct 2026 at 16:01, =
Jane Wells <janew@planestimations.com> wrote:
> Hi ,
>
> Just checking in in case my previous email got buried.
>
> We support developers with accurate CSI cost estimating to help reduce =
bidding risk.
>
> If relevant, I can provide a sample estimate so you can =
evaluate.
>
> Feel free to reply if you=E2=80=99d like to take a look.
>
> Regards,
>
> Jane Wells | Sales Representative
> Plan Estimating
>
> Click Here to Unsubscribe
>
> On Tue, 22 Sep 2026 at 17:33, Jane Wells =
<janew@planestimations.com> wrote:
>> We specialize in accurate CSI =
estimating solutions for developers working across residential projects.
>>
>> Each estimate comes with thorough quantity takeoffs and structured =
reporting to help improve bidding accuracy.
>>
>> Feel free to tell me if =
you=E2=80=99d like to review a sample or schedule a short discussion.
>>
>> Jane Wells | Sales Representative
>> Plan Estimating
>>
>> Click Here to Unsubscribe
