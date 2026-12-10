Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896550;
	b=wxVluqjDomBG5Pj+tqgSZTOX/JL1JP6Oa241TK3s5t14ZfwySHDnI362bOOE+aUbPAPw
	 Ak7V1ytrxPtV6PzgO+ftnsDAD75jqoJGYkXFcO32SJai94U5PiqEskr0zOVrrmlKeH7nD
	 kPtI4n0RZ5bagtM1bTuWuKX270ya2yCZRGELT4ExXSs2nqwj7/ZkyG51pewhU++mblH1O
	 pw59qSON8jNS5uESOmXQ5WNqZWbkEWWJ8xXOwGTa2SmBM48vWP3O0XnjOJGgoj+LJXzaS
	 1xIsMk9npK81gar6XH0sl2/SILZSIiKbQ6ioDtVditM1HieTC3pBXbaYu+dMGqo616Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896550;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HWaKcTBAxwNKaR789IMZfq5U9ie9q4h5AHoaSFJ3Wcc=;
	b=B9bZh4fjhqSHBJJ3ZpDEvGzBM5ZdxPdVG4tpIMPiwmVWzOtWqvw8OfbWmy8XWr2SJZCm
	 DbtT0BcIkBvJ2jMmhYeHneDaY0Xif1KjlEItX0Mcf1/kkH1Fup9yCUBlhlqBrnTntQpT5
	 EcGu+Ebg6T2yY/U6VLlpkghWFFZfoPApbYmpAJ81u7LuuHzPSCbyNsYY6GxQ6JBQHNPvH
	 gg2jDHfzBXOl6yCSbOGOmtngVlvtcdZuvQxVaYzSTUScHs947LLq4/X6mb5qQGfmcNPOu
	 HGHA8cHt0Q/+RpnNaWPWmZHPlRIIz9JPWSiT2P9myyJh+3vUXOr3h15YrsTMUtVQQGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjRFoJMB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96FF606A31A;
	Thu, 10 Dec 2026 09:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjRFoJMB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43F4B1F00A07;
	Thu, 10 Dec 2026 09:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896550;
	bh=HWaKcTBAxwNKaR789IMZfq5U9ie9q4h5AHoaSFJ3Wcc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hjRFoJMBUmRa0QiFCYqMJTH24hvw47RP294+sKUIMR+TczSH1e9FRmzANbZZFykkr
	 pdn82QDpqrEUnJG/BUkkYBsGcPkNTTzWkwOsKh2uXrZCZblPLTJ7z0JeB5eZ1z66NC
	 74J2X0aOsHPps9E7UGhrqsPSn4EdO0R2aFtn8iqQ82VjlI28u1BXUZyRoeM0y0IFj2
	 jCKSAvI4sDT2/g854caEDmtMVGZlFgL8vGJCTlKI0wct7ddjwokeOK80gT8egEKlxF
	 V6HitMLC8z0K6rmJHWbPcoGOGNU8GpnKnemhG6MZswUqOWW1/qrBZSxY43RvaJiRAA
	 HYYdXGRJLTrWg==
Date: Thu, 10 Dec 2026 10:55:46 +0100
From: Christian Brauner <brauner@kernel.org>
To: Jan Kara <jack@suse.cz>, Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Amir Goldstein <amir73il@gmail.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Miklos Szeredi <mszeredi@redhat.com>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+f968afcac117a84b7f14@syzkaller.appspotmail.com, syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH v2] fsnotify: use rcu_access_pointer() to test the mark
 connector pointers
Message-ID: <20261210-enkel-geraubt-kiesel-2b1c9b4ac9e7@brauner>
References: <20261204055335.1900438-1-zhangjiayi1014@gmail.com>
 <hzfay3csh6ozmlgmiybgdqud6statzvl7ndhw2d7lc7hhekcdr@djsjnyv22wbl>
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
Content-Disposition: inline
In-Reply-To: <hzfay3csh6ozmlgmiybgdqud6statzvl7ndhw2d7lc7hhekcdr@djsjnyv22wbl>

On Mon, Dec 07, 2026 at 05:06:52PM +0100, Jan Kara wrote:
> Christian, will you take it through your tree? I can take it through mine
> as well but I don't want to sneak in the mount.h change behind your back
> ;).

Feel free to take it. Amir's fanotify partition series conflicts with it
and goes through your tree anyway.

Acked-by: Christian Brauner <brauner@kernel.org>
