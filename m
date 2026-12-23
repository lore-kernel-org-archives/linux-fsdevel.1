Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036972;
	b=2FyLTqjSE13GQfRGyhDKihgwMn2ulcferV7LTPHlvHyCZF0ir039+BDEYpjhz0ubzV+v
	 U5247qfyvsRRTE59VbGkG/bVVk2ol0KYpv2T8VguOY6jzjsFvOnDJGOk1no1qGluvcbv9
	 fR0loi09hfRuYGQauCE4Y2hpr4b5Tr0PH7AfiybJmXfQsoKm+Kuxjh5OhZ4g8aoVKusKH
	 dZhVozI5x2S2VzVfXtQ6hADKBfMp9G9ePCKLSTQIuA5G3RSKLkZ1roVha8D4DbJqslkbb
	 Gdo9u9uhICua5wK4LhgXbGI9xpEHP829ykzcg3GFiJvWJ8maA3tzscaWTSSreR6qHAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036972;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=EgNKiE+ZpDXOQOji1dNNm8aZUNykRTDNa87gTfNGgR8=;
	b=W9/31HuK0dK33/4CnA2PtSrsLb+mqy2S1gQzfY5qRItPjoTdVckeb3j/geuzbTDS50zB
	 +j6R+F4XW0Ke9sl9ZbKFizROM6zj0QwfODGBnBmvk5oLu1d0HjMJHcYhcu4gl7rk3BIfb
	 Zhs7+maZfmhOc4no0i4paVGIlIwgyZn7+aEL2Jao0nceDMHubZ+Dx5Tiv278yn0p87zrS
	 Y2T2uV6CtmgGGC1xLoqbJ896jM3x/18SaLjwt8AzCLc6MGOeR9ymuP+bJRDnKgGUdwZCn
	 5KZIqEXPFykSUNWcfjk5yjayrTyY8PzwiMuSCa17/NVe7ppm2pD8vqxsPMg2kLb400g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=euJrQWeG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE93606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 14:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=euJrQWeG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 209D21F000D9;
	Wed, 23 Dec 2026 14:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036972;
	bh=EgNKiE+ZpDXOQOji1dNNm8aZUNykRTDNa87gTfNGgR8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=euJrQWeGTZxtv2bQxdd1Cv2Su/8bujHnI/ZV6QKW8vq8jXlSZkIzpXFX2HckL5hM3
	 JkSdPh+uJFnk1zbiDXWApxyTmNOtDxsyXBJD4xarNZl+EWhGz52e5PHpjmFE+53R2V
	 ZUjDQpJYIUyM4Tt+nhb7FK92YwNavotxuKD/ShoK2Ue0zVEqPjAVxmdsaSusJz63+J
	 dH4bKqtIVxEDE0/Fg4pAqmjY2kp1hzLskgcakFULNBsjg6F9sD8nyRE6PRbfVma9nV
	 4GvZpTsmXafe903jjwtj/y7wdtjv48qDMpHRYAaJl7bWJSE5JbntbEfVGDaoI+EOTU
	 Bw/gnRgzSYyTg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 6DDBEF40068;
	Wed, 23 Dec 2026 09:42:51 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 23 Dec 2026 09:42:51 -0500
X-ME-Sender: <xms:690ra5DdVMHVSRa2SxZ_sw_hokFs4kSbDSo7DqTxcWYYTRQOUcozOw>
    <xme:690rayWKgIw-8y1YbcbDTXagP-0_0H1ue_DpwFBwmSnw-xa-3a-7iwr6IswntKif4
    uqrKCqygEc11VL3laW03wVJXYPCr4nXAflZsF0MJ3X2UwcbI-nfEQY>
X-ME-Proxy-Cause: dmFkZTF4EvLtLAWX0REz2Z/Nqsw5PwtyRjFo3megf1j6IZRHz0fo0t+qA8NJpfl8qQQWzb
    50uy41kXqVv4fC0BoQPaIfy9EGKiffTE5jo7OSRdx8uHYuR0bOkLxmkpYeiPlAbuv7wK0m
    XJofbD8VPJJwwa6P2Fpq5a4jN5PSUQWQWF/LMpteMKaaTOAcrH8petKDB5Tksp9XqZNYSK
    C8Wb1f2FgKCrfqXaKVb0Nfn6iCGdSYs7zDrigWvJy0GjCD54mmpYy+0TTClGuWCbkQ6OJp
    a5m57KQuN6KOwmJP1poiCtaaLJ1vpJ/67XPbQ8NFw8PxiDdY+DGysN3TUuqq9oouwXfSNr
    EqouxCPiPc4ANbCs7jG7QXBKXrazRAjogfqoASzDG5s8yUoAcM1GQIIbQZT3k/PzQGxnRK
    TrOJbOxy6LVhOmRUtZ81Ic18PrrPz84UjyjQwJuP/CzYq4MeaPjpJrLg/WRujTtFwN1pFB
    rZUbR/1kzGLBQmjX/KT/E8nezjvKAiyUsYQmtb3zFKgZRHldt2d4SQ1ZsgWUM5rXdixANO
    C0VJm/LWpLoxy8C744PamVic2i35Tx/lWBcgpL2ymtWdUnaWxNuArF6hEnobYQ7vnm1X+I
    Rs/zrkqhyUyxpSomtTWkta+cgbQ0W6mfP3Rgm10XRFs8JbS4CHA84bl/XDRA
X-ME-Proxy: <xmx:690ra2tHWPfeKVDLx3EE15sNmXIs3wt9PmCxJ7dHJCMQO8oXENVXTQ>
    <xmx:690raxcCZxrPbOM95LGD0ti0vUqv2dAx_At7vkH74F2l30b1hScXmw>
    <xmx:690ra8n2sDyuma9yFHXdpkzQGtBaEmDH-FmAtIil0THLS-77YE9UzQ>
    <xmx:690ra0C6z2bKfLK6wyy-1yb_f5Se5ToN0ggvGL95W3Coc6MMbxP5zg>
    <xmx:690ra2OPQiRF1TYdvfrqclPpxL8YEh1foxaw3nQp0EyiOu4041mCCc25>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 50BA2780075; Wed, 23 Dec 2026 09:42:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A0V41plNWars
Date: Wed, 23 Dec 2026 09:42:31 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Benjamin Coddington" <ben.coddington@hammerspace.com>,
 "Christoph Hellwig" <hch@lst.de>
Cc: "Mike Snitzer" <snitzer@kernel.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>,
 linux-mm@kvack.org, "Christian Brauner" <brauner@kernel.org>,
 linux-fsdevel@vger.kernel.org, "Jeff Layton" <jlayton@kernel.org>,
 linux-nfs@vger.kernel.org
Message-Id: <b3f82396-2c2c-4e21-ae13-8d9b06692b6b@app.fastmail.com>
In-Reply-To: <41D6A2D4-26C6-4DD1-8A5C-5974BD17E975@hammerspace.com>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <aybV-VcjXdxKfNNf@kernel.org> <20261222070233.GA7845@lst.de>
 <41D6A2D4-26C6-4DD1-8A5C-5974BD17E975@hammerspace.com>
Subject: Re: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip redundant
 DONTCACHE kicks
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Ben!

On Wed, Dec 23, 2026, at 7:55 AM, Benjamin Coddington wrote:
> On 22 Dec 2026, at 2:02, Christoph Hellwig wrote:
>
>> On Sat, Dec 19, 2026 at 02:07:37PM -0500, Mike Snitzer wrote:
>>> Can a maintainer please pick these fixes up for the 7.5 merge?
>>
>> Only 1 and 2 qualify as fixes, the rest is still as controversial
>> as ever.

Breaking up the series and moving 1/5 and 2/5 first makes sense to me.


> 3/5 reports the counter that 2/5 repairs, in debugfs. Jan and Jeff have
> reviewed it. What is the objection to that one?

This isn't an objection, but pedantically speaking that isn't a fix.
Neither are the other two: you even used the words "clean up".

But I agree that these need MM maintainer attention. <nudge nudge>


> Mike, you might add that to the 5/5 changelog, with the kick counts and
> throughput on nfsd-next.. I think 4 and 5 should probably go through Chuck
> with an ack from Christian on 4/5.

NFSD is lower on the totem pole. Generally subsystem maintainers (eg,
VFS, MM) prefer to handle broader changes themselves rather than Acking,
these days. That's why I asked that these to go through MM rather than
my tree.


-- 
Chuck Lever
