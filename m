Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126718;
	b=dRGJdm7rdw24eRUXWXIXMvwtJo2LlG+klwiIGW4M/HO7bopiXlZ8sqs5w6LUndeuyOrX
	 aE6Nnip77kaF4XrU1bvlrbD6XRYxCkiaB1Uq8CvEn1YFV8YYzi6kqM077TmVJE+L86yjg
	 VCaMjIlh9WZsIM9uOYD5sONhYZy/4rHj6Xks/MW9xgI2BfXERFZpVWj6XldtHrAcc+lss
	 EQC0HCUpR6O6ZTyeD0mvS1uPgVUQIe7Ywu5zw7o2v4M6plr7ea9gB3h84ZEiXIvFtTYwx
	 rKhP1agsTeI77jwiinFgIaHw0lsO1g9tgvhkcyRtRXSmpCJLLCtf8si4AQj2mV4zT9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EuZmd6Yl2kg4Tee5wd+yjU6tBD1xr91GSBiiJH7K24Q=;
	b=v2l7xdoK4n6tRGSK3nmkZWanjKd0z6p43Vv6L2l/W9z/cQjDhjxmvaGF+43nj1qcEEoI
	 v2hDgp3zBLGnf5Vp0C3AxYVLes0uoebXUn5Kh8JanQu0fl7mWCnfSusNT92TlRGizVhHK
	 jcZyxyRj08pXEAQTAmwkFa5QA21Cvc178PQYYyUQSyWnyXPpwFWOgGbwpf8KSmQpPp7ur
	 y+PHK8TRjwg9vzMla8h26slo2GiTQxywgBmqH8pwcHdwQUORN5dLdYvoOkaKllAptW9KD
	 bnzi7gddi4rBxljM7cNA6iTHSNW5A1H8zaJ4KfW2cz1qJvB6HyUYofVwlJhHMGVoZeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gd4M41nk;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BAB606A31A
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 01:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32BAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gd4M41nk
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dd762487so62852716d6.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 17:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797126717; x=1797731517; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EuZmd6Yl2kg4Tee5wd+yjU6tBD1xr91GSBiiJH7K24Q=;
        b=gd4M41nkTJ38cA4BhdHqnb8ikmV/rFauQ4Vraf6/CZK4qPwuxMkXPBHGN7VBcRS4mk
         n2IRHRztvFY4Jr2N3RErqpDVvcllII+uzjz9cSRmxx6SMZxEYU/h0rzuHR7JPca9b5DN
         fF07uW6DmY4QqXPnoxGbDnWIxHmP4duzIfn39vX3NVL4ZWEGehq4jFVqbX5i0N9vA7BO
         6u1G/tRDiqp/hG2j94pvddK4ogP7lQEkO29dDOz8S90ZXN11U2AWusTwfl798V5uA9vk
         H6+fN10OJRPw1IYPuklOs0MlXA/aocx3+oPf8B6EgA+S+yxKw71aRcubiaUmcZ8vi/n0
         j8/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126717; x=1797731517;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EuZmd6Yl2kg4Tee5wd+yjU6tBD1xr91GSBiiJH7K24Q=;
        b=P+L91wqdQyMR8cXacgkUuQA1mMjOtjErfQqKixA+YKRGqQuPPUOo4m69I2pVcsWmmc
         I3wGQkfvyhvVT1IkkAjDoMFITcOX4LRsc2MKyqLiCYiAUcjDfxy88sOVwwsFInFgn3UY
         hXERDwHDe6VMj/WfouYYcNnPGkc9egL05KOrtDPObRRLo7gFc2AtBGevWOztevKPVBBk
         CYi06wNwVyh0Sr4BzjgdRjuu8GwKRfrefoSokVOu9nsaXZ//SZmxAzHGgw3jQUP0var4
         N3awb7V/HZCu0PToQMZJQ4cazJitBFrd7kM2Mq3hkEoLZGDxdtnyISQqxgv3ToVP+oR6
         6PFA==
X-Forwarded-Encrypted: i=1; AL+hErGwy18gTILVrvAsQHVD6Y8macOPdjGLFawKGIafF0sT7guxVSHTXurf3t0hm86MPJUzaol2Eo0aBA2dw0o+@vger.kernel.org
X-Gm-Message-State: AB4q+uHXCI/zt1IDZqVps7AVc6s6NleElqdnL/djeX07QxvDC1n4BHwa
	whxNpLVC9508Ajbs2WJc1r6uR10TlIguG/jPEwDaL0R9eoN1GhyfELaekbNiaCl+SR3sRxZWpDE
	XdYeW8I+ZAQ==
X-Received: from qknse22-n1.prod.google.com ([2002:a05:620a:8716:10b0:94c:4b48:9001])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:3952:b0:93e:c12c:f147
 with SMTP id af79cd13be357-94afdfa3694mr568640985a.81.1797126716950; Sat, 12
 Dec 2026 17:51:56 -0800 (PST)
Date: Sat, 12 Dec 2026 20:51:56 -0500
In-Reply-To: <179703552431.3535708.10498891985402384778@skku.edu>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179703552431.3535708.10498891985402384778@skku.edu>
Message-ID: <willemb.164686ea6dea9@google.com>
Subject: Re: [PATCH net] net/packet: reject MSG_SPLICE_PAGES in tpacket_snd()
From: Willem de Bruijn <willemb@google.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, 
	David Howells <dhowells@redhat.com>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Cheng Yongkang <teel4res@gmail.com>, netdev@vger.kernel.org, linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Kyuwon Cho wrote:
> With a TX ring, packet_sendmsg() hands the message to tpacket_snd(),
> which sends the frames queued in the ring instead of msg->msg_iter and
> returns the number of ring bytes it sent. That can be more than
> msg_data_left(msg).
> 
> splice() to such a socket goes through splice_to_socket(), which passes
> pipe pages to sock_sendmsg() with MSG_SPLICE_PAGES and then releases
> pipe buffers for as many bytes as sendmsg() reports. Splicing one byte
> to a socket with two 64-byte frames queued in its ring returns 128, and
> the loop releases an empty pipe buffer past the one it handed over:
> 
>   KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
>   RIP: 0010:splice_to_socket (fs/splice.c:827)
>   Call Trace:
>    do_splice (fs/splice.c:863 fs/splice.c:1304)
>    __do_splice (fs/splice.c:1386)
>    __x64_sys_splice (fs/splice.c:1583 fs/splice.c:1565)
> 
> MSG_SPLICE_PAGES is in MSG_INTERNAL_SENDMSG_FLAGS, so only in-kernel
> callers such as splice_to_socket() can set it, and the ring path never
> uses the pages they pass. Reject it with -EOPNOTSUPP. The non-ring
> packet_snd() path is unchanged.
> 
> Fixes: 2dc334f1a63a ("splice, net: Use sendmsg(MSG_SPLICE_PAGES) rather than ->sendpage()")
> Suggested-by: Willem de Bruijn <willemb@google.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> This follows Willem's review of the vfs patch that clamps the
> sendmsg() result in splice_to_socket():
> 
>   https://lore.kernel.org/all/179607207060.562302.2730435649142138817@skku.edu/
>   https://lore.kernel.org/all/willemb.ef87710a3fc0@google.com/
> 
> That clamp stays as defense in depth. Replacing it with a WARN_ONCE()
> in splice_to_socket(), as iter_file_splice_write() has, is left for
> after both patches have landed.
> 
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype. It reproduces as any user, in its
> own user and network namespace: a one-byte splice() from a pipe to a
> packet socket with frames queued in its TX ring. With the patch the
> splice fails with EOPNOTSUPP and nothing crashes; write() to such a
> socket still sends the ring, a splice to a packet socket without a ring
> still goes through packet_snd(), and psock_tpacket passes. The
> reproducer is available on request.
> 
> Tested on net 035e85510185 (with KASAN, without the vfs clamp); the
> patch is against net.
> 
>  net/packet/af_packet.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
> index c93a7ff7bd89..77b2a7700c13 100644
> --- a/net/packet/af_packet.c
> +++ b/net/packet/af_packet.c
> @@ -2799,6 +2799,9 @@ static int tpacket_snd(struct packet_sock *po, struct msghdr *msg)
>  	int hard_header_len, hlen, tlen, copylen = 0;
>  	long timeo;
>  
> +	if (msg->msg_flags & MSG_SPLICE_PAGES)
> +		return -EOPNOTSUPP;
> +
>  	mutex_lock(&po->pg_vec_lock);
>  
>  	/* packet_sendmsg() check on tx_ring.pg_vec was lockless,

Reviewed-by: Willem de Bruijn <willemb@google.com>

Iff this would get respun, it will be good to explicitly state that
this has never worked.

