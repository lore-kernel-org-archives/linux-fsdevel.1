Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101638;
	b=5ZXXmx2cGaSTzzfe+5e7kQpNUnU/o7VgFzw+v8M3lUvsT12sNlEYMBQlrxGo2UQId8ZG
	 fCGY5bO/lFoX4E08S2T0OUtWl/LwKeaPQFKW2cmlsaE002MKHBsJQ96wSV/u6sPxZC5ym
	 t3NgNxYwLfxBxYXCGnFEI87fNQPf2yRPuAK3Hy6DMFZd9pSInhnSQwZo64zozjyQKA/OE
	 xugOXYTiCM/yZuH5PtcdFV9K07W539Tjlq75/ar4ZXCzi4qYpJR44bQHUOpFaVchH7UpQ
	 moq0Ech3F1b6mXuPQUsspo2/4UqzQnKmLx1Jzyc5amYC9YuM5pWzKZzPafxkHw1TJjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=qLpaw0OQbPj622/2xeL4F2KAwoy+s0x1lwjN+qCAA5sPPkPG+lGDTnjqf+zc5sSXTWxI
	 vyla6634jsJZ9xgsc+iT5Rwf0eFp4nGuaW4VazvVoOF+wVOq88+zQItTb4qOolIzDQEgp
	 vUQM9NQq5ldLckZMi4T74T88HmyJ9u4NWXDgx2ZLdZXokftgTJrpl1gBxLgA9mZcEwlIc
	 Dy3q22g69BwKjbz7uEm+5R+C54f+U0a/nIWpypxYMRMWS3gU3nKGm/XV5woMqSfYFrW9m
	 7uG5E85jKuZoGZEHgpqq6pSSjZx6o2XEPs8+NZ8vhRtwqJcgU7PWf5RYU+qtu7z7dfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lk0fTw32;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFB7606A31A;
	Thu, 24 Dec 2026 08:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lk0fTw32
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C731F000D9;
	Thu, 24 Dec 2026 08:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798101637;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lk0fTw32EF6kdOcWtbJhjTjm0Gja3xvBHJvsyZQE/F+q2r7nr/NqWZdHq30M8lIE8
	 XDH/iml1Rhy9HmT9uWUIhqGg7q7dmn6EDKFBxt26k19tPesbayZvKpfMvsfPA/1zyz
	 aubnYt3jhE/Mrhbq5hX2tIfhE0Vzntxt5iWSzaQhA9PAQKFO0pM8V6kzIDBdSGXebg
	 YU/uqf2ITXgxfTrxQnpMQpboJ62s8ww4UCCccJBgeNuNvocPtc3u5rcGtF2ikIrhCx
	 HGd4OvQZNSJOFLM7n9CA3AqLZb/YggX/7IrYBT2x0+dGrDQu96aq9dqOCRsbmr0sRn
	 ygBVp08SX3hEA==
From: netdev-bot+sinfo@kernel.org
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Jeff Layton <jlayton@kernel.org>,
 Chuck Lever <cel@kernel.org>, Alexander Mikhalitsyn <alex@amutable.com>,
 Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>,
 Amir Goldstein <amir73il@gmail.com>,
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Jason Wang <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-fsdevel@vger.kernel.org, linux-serial@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] fcntl: store the thread group's pid as the file owner
Date: Thu, 24 Dec 2026 08:40:36 +0000
Message-ID: <179810163603.3287.15242752535683450841@kernel.org>
In-Reply-To: <20261224083726.13969-1-dennylin0707@gmail.com>
References: <20261224083726.13969-1-dennylin0707@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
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

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
