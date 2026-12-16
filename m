Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418918;
	b=vKLTzaeVVSFRDFBIIR0eLsG8wrLL0OgNiv2heXiPY6Ep/7P5edzzHwScVrBOca+nzER1
	 Oy9/qlc1ovpiGqCCtHGEurt+/2Fm9QsSciiyN4fVF/GnmQGNvx2ogB9NcqC3okxQAPvYB
	 A9WeutIHR1IdlBIaOcMdxSXnTmBOuIidqkIxQwpcoVEJwunXAj4AbosYXUT9lpKhEF2Vs
	 h+hs7mqFjI98PowU8WXwC/rrw0sItBB5ctCFS7H4cAQrSVzp0/DT2V/LkMj2kNoW22c79
	 8duIoVz3+vZxAy7tDtshX47HOTk20BqiNuxtq1Z0T1QI0r31PUJUILyjB0g9CDgao2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418918;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cJ5+36J1gdcKD5nLza1VYNxmjVKrcHA5OxWW4s5DFPs=;
	b=NRQR3yva/bBUyds4O2qV9U9H6H0xpdclpHcEaG02FEJRijqVXmvroKG9U0tdim/Czngg
	 e1cHp9sZRxTU7mDK3sk2r3QCb9xP3CsVfPfqN7yQNcVIM+4zyhd+HMOQucFV+eSZLsF7U
	 wncVh9xbMCTPVa3B8Gx6W4POWE6YkbvwYpCryxQltu70vX+j2YR1HaLFOsQDl99+GC3hV
	 RPvB1vRNyT16cUS0e2jgn8ARr0rlQdmravck9dbOKc6dWM36Ema9frxg7Oi5HqxxBOUps
	 WY3jdfbjfEffD71+sByp0Cl3RmHriXSr4ETz9jjLRPCOUykad8HupUwF+SiXFGxb9gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC839606A32D;
	Wed, 16 Dec 2026 11:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC839606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 1729cd2ef94011f19a56ed5b684f684d-20261216
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:e8c45900-39b6-49e5-a2c4-55bcc38dfc57,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:971ba7886a0f454439f089a15e95a74b,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|136|865|898,TC:nil,Content:0|15|50|99
	,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OS
	I:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1729cd2ef94011f19a56ed5b684f684d-20261216
X-User: liwang@kylinos.cn
Received: from [10.42.16.85] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <liwang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 2132013104; Wed, 16 Dec 2026 19:01:48 +0800
Message-ID: <5e28ef30-c8e9-4e86-be0a-910c7a4179a2@kylinos.cn>
Date: Wed, 16 Dec 2026 19:01:45 +0800
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] virtiofs: flush the done works again after resetting the
 device
To: Yuho Choi <oss.patchbox@gmail.com>, German Maglione
 <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>, Miklos Szeredi <miklos@szeredi.hu>
Cc: =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261213062917.1520799-2-oss.patchbox@gmail.com>
Content-Language: en-GB
From: Li Wang <liwang@kylinos.cn>
In-Reply-To: <20261213062917.1520799-2-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Yuho,

On 13/12/2026 14:29, Yuho Choi wrote:
> virtio_fs_remove() flushes each queue's done_work while draining, and
> only then resets the device.  A broken or malicious device can interrupt

Before reset, the device is still active and not yet marked 
broken, so this is just a normal completion interrupt: drain has already 
flushed done_work, a request finishes before virtio_reset_device(), and 
the IRQ schedules done_work again.

As for the virtiofs security model, the host is trusted. The virtiofs
device is virtiofsd on the host, and guest memory is already mapped to
it; the guest cannot stop a device that can modify the virtqueue
arbitrarily.

So I suggest rephrasing this to: between the end of drain and reset, 
the device can still raise interrupts for completed requests and queue
done_work again.

Reviewed-by: Li Wang <liwang@kylinos.cn>

Thanks,
Li Wang
