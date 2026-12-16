Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393614;
	b=Nf64lY67ZmWZ1md94Kp0rjaX91t4vyxANF9bFxlAcROCjd2/lSRhnGIYdo/wKugd5v3o
	 qrHaIhAs00fD1QeabguLMUX5EaG7jCQc478KegPbF8eAFim22VEu3H9ViHNTiG2C+ZRvf
	 U1Oo3aE2QNHm1oH07BzagaBaxxdajZD8cqfyeGPdupXc+y4jIUrGMBcM3722Vm4Vxevnh
	 iGmVb/iSuvhjcfdLvpc2qBULZXh1V48c/F4EMa96kAB4dO4zMAhoVqEdn8DwOw36d/6FZ
	 Bd1gJx+XjZRguqsL6DyIeAR3XhBFbszPwT7vE/gjGXvGE21NllHNYpT6zkruAC7fwTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393614;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Fg+A8xQBLgnt5UofKvdddk/k7iLxNNz5saAOaqQphUE=;
	b=l1soTS+sIKSOBoVckvW1YvFBWiNyKW51hWU2VFlIcp6bLaI7Uz+cBhSLjCTwz2wM2Yh5
	 4upfg5Q3uvvM5tU2k2wpiFqcZOiZGJzMspoErhCSksSdneclpZD31wbbxxySYzttBs2hJ
	 KCymE52+KTcowdgjC/VWxrJTgBiXEICNQSQPn7YvdOz6DUTSKzd/arm8OYQ0thqyrnTMl
	 +2ed8872Gjkhg3tC0yyCLSs/va8T+czoKcWD/MbfCQhzsFnHdPU2eWYBAnihPUEXzNVEp
	 90LqlIesDfiv29mh/3bVBT+OPdTyc7L8RZKZN22wX5D3ByIYQCTUJNS60smOE0pqsPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDnBkRmz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7D2606A338;
	Wed, 16 Dec 2026 04:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDnBkRmz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62D921F01565;
	Wed, 16 Dec 2026 04:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393614;
	bh=Fg+A8xQBLgnt5UofKvdddk/k7iLxNNz5saAOaqQphUE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LDnBkRmzt7gRGfrnonWfUmgJQpJ0zrvaTcK2GfYnikTLrWW8EoL+TvRlDpCBQQQux
	 is3USqJHbegjVB3Wc2hy5YMQAlWahPw5o6yLpt+g8gwqCHQlgmP411L7YV81wrSSjw
	 TIx0ON07kY9MSz8OJ4jtPxO2HgJOZhmcJbu5Ges7bachdwuNgXD4WAqkNtrp5rnLYt
	 40Q22tt45TRPBzAODDiOt20SA7ZPeES9o6RthZ8yFnXW2OnHRSojjFq6lVgXmj4BPl
	 xEYrOdjFQw2Up9vu2CQBULkE/pyOAlMvNMEkkMCt6N5OEHttdj8wSNqn6o75TphNnH
	 cYjcaXS2AKJrw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B58392ED48;
	Wed, 16 Dec 2026 04:00:14 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net/packet: reject MSG_SPLICE_PAGES in tpacket_snd()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739361289.846116.16994674166370384815.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 04:00:12 +0000
References: <179703552431.3535708.10498891985402384778@skku.edu>
In-Reply-To: <179703552431.3535708.10498891985402384778@skku.edu>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: willemdebruijn.kernel@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 dhowells@redhat.com, brauner@kernel.org, viro@zeniv.linux.org.uk,
 jack@suse.cz, teel4res@gmail.com, netdev@vger.kernel.org,
 linux-fsdevel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 12 Dec 2026 18:27:35 +0900 you wrote:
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
> [...]

Here is the summary with links:
  - [net] net/packet: reject MSG_SPLICE_PAGES in tpacket_snd()
    https://git.kernel.org/netdev/net/c/a219d9ce3b85

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


