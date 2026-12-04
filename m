Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383583;
	b=ottpkxE3AY7HVJrwA03N10fVGFFNX4Nf+siYf+2LqT62BNgqclgHlJwiJnxMBjfpCTCR
	 /6jDNygnhAgEGRY9EfsyKzIoAJxq/1B/5QtJnkCCPEoEvPwtRBCS8IbJZylpvfHLjvD02
	 kIRG2JwKUWYMqrKA5M/vSZQbCijYC4GLPLcMTs5B4JviV/eGrmD0oUUjF6y4l6tpaE/16
	 zfVYV2JL6H3Z0Co62VvKm3y1MiD1x//24bIr7Qcc0tNth0Zj1O+8RhVxxd+s5cUUaak5q
	 EkexP8R1Da8F76mjlpO/1Zc+qJCnZOo1FzV3rT6uUq4uMVvZpLUnWkQJg9FNHOuXjVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:From:
	 Content-Language:Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-PPP-Message-ID:X-Rspamd-Server:X-Rspamd-Queue-Id:X-NC-CID;
	bh=vP8MZAQfuYsh7SJq5Eo4m9OoyoeZLD7X7KbM0Go6wt0=;
	b=GXV37qFT/oMyWxbrprgSDjT5l4mx6DZIRwY4dyuKxnzjUPkjo4Aelam3Br4zOKpylXiQ
	 QbTApU5b/YF5WG7h77tcK4dLkuXwzXFxGQ0AV+a6BtBABs18R7zXTMI7wq50H6GCgPqKM
	 ubIgul00RxYnPnt6TzjxkkQ0YzXb4mhQT2SSI/ME/T1MHnlgA9T20wjm33W9ih3FK41pG
	 e1Yw1KWGD9nk7XXQN3MhORNOo5wCBz09nBdEPQ34+Lues4HwMMJqVfhavlI8Koi8cgpEt
	 ElQCQsSmys6j+3xFYxub9ucfpUdO2+XRd99e3Y5IyEqu8AeZebVRdzZZE4V/Wmgw0Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=AlxAun3Q;
	arc=none smtp.remote-ip=188.68.63.162
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9184606A32F;
	Fri,  4 Dec 2026 11:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9184606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=AlxAun3Q
Received: from mors-relay-8201.netcup.net (localhost [127.0.0.1])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jgq0k3BbSz47WT;
	Fri,  4 Dec 2026 12:25:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796383510;
	bh=vP8MZAQfuYsh7SJq5Eo4m9OoyoeZLD7X7KbM0Go6wt0=;
	h=Date:From:Subject:To:Cc:From;
	b=AlxAun3Qdir++3BumHcA/dve4XuEcHu8DcIgXpJf/NNmBzqIwv4HoBaZwbviM/6Z8
	 dr/A0+mAwZYKF1cm8Fv/Age3noKbK82wuDmuR5DgCImBssZR1yytRk8QGU62x6R6nj
	 zeRVJJ0FiL+Df32lw235bREWUrGnLVakk3nsC6pdTttTFp/DImUnlQeKw3tFFT3iuM
	 lu2F1CPEaWyGRG7yRnNQ7dGlAehJAfJANPdzFgIF+Rqh4xfX3oZ70hFmvt6yla840l
	 8erkt6lW/ax13XL0dpA2OCBFyvlFizjpobvSoKsrlTzBqUiFMDOsWKth4L2LHXr5gc
	 4vUOj2qs0hvgw==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jgq0k2JLlz44Bp;
	Fri,  4 Dec 2026 12:25:10 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jgq0j2dGYz8sZd;
	Fri,  4 Dec 2026 12:25:09 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 2C35D5FBAF;
	Fri,  4 Dec 2026 12:24:29 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <43983966-5807-4267-a81d-02e9fea2d7fc@leemhuis.info>
Date: Fri, 4 Dec 2026 12:24:26 +0100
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
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
Subject: [regression] WOF compressed files broken in ntfs3 since 7.0-rc1;
 fixes exists, but are ignored
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 Linus Torvalds <torvalds@linux-foundation.org>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org,
 Marcin Mennemann <marcin@mennemann.net>,
 Linux-fsdevel <linux-fsdevel@vger.kernel.org>,
 Linux kernel regressions list <regressions@lists.linux.dev>,
 Christian Brauner <brauner@kernel.org>, Senjin <senjin@hatchling.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179638346964.1296748.9907760202132058737@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 2C35D5FBAF
X-NC-CID: 887GUvVTrKLOSeqttzcns/YSmgFwGNd5xYwE0Z9tvqFeYKEKC3E=

Hi Linus!

SEEK_DATA/SEEK_HOLE is apparently broken in ntfs3 for WOF compressed and
dedup files since c6132696772839 ("fs/ntfs3: implement llseek
SEEK_DATA/SEEK_HOLE by scanning data runs") [v7.0-rc1]. Marcin Mennemann
and Senjin (both CCed) both reported this in October and provided fixes:
https://lore.kernel.org/all/20261005223318.19303-1-marcin@mennemann.net/
https://lore.kernel.org/ntfs3/6adc95fc26efdd1658b01fc5@mailersend.net/

Neither afaics got a reply from the maintainer Konstantin Komarov -- who
should have seen it, as Konstantin added a bunch of changes to next
during November. A prodding from Marcin didn't help either:
https://lore.kernel.org/ntfs3/20261122144302.32486-1-marcin@mennemann.net/

It's been broken a few months now, so it's not totally urgent; but OTOH
it's not an ancient regression, and users tend to be somewhat upset when
a file they expect to find data in is shown as empty. So I thought I'd
at least tell you about this, maybe some prodding from your side might
help -- or maybe you (or Christian, who's CCed) might know somebody who
can evaluate if those changes are safe to merge.

Ciao, Thorsten
