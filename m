Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897421;
	b=LMr9/KzLOkli6NtZzgYIf2aT49j7MaUsQH+Uu27FkZEnKmqj4D8LAkItEfa95HJeWFUr
	 IMXneVtihC3aCggPguTdy4mYy3DZ4zOItFE0Sa3JRduSKhfA/1xsM91yqQO2XODpKcr/+
	 kcBsYHxQnDTA9gDK4GF4q3j+Y08/xjK3LZcx0dLN7CBtLIzau6VvmGn9x5COJT6gH8XHq
	 XHnA3RTZqk2RX79K60k8MBHWHXVo8ijEYsBveWJbv11UOocF5tG1zKqVFtExCLSFLn2db
	 PS34E/E7Gh/Lux6OcHMNiRV9PLkrA3s1qq2xqyKGTh1wixhyCoJovg3jqLV8caEdQuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RTYM7a3atQtYl0hSXPLLSDl2eLjGAiLb6xNrzGfQSj8=;
	b=TShkNd84uGtgRyrCTryNRBkvWLshKr2ryWgcRfyjHPZOORsioxsh5A25ZGfezVutaK1W
	 r+nqHXoPBWqXRf7fsQJCyMwx/pwrBPbXfq8QCBKkvlv+91mYb/d2+dq414qqMpBWMbOAq
	 GZi58ozH5ZYNpij4cttgcTidcDG9E8qhqNrNVlfre+1O58O/rgjZB2Id3gC3wOFSfAj42
	 3Pt5pioBCn9jUO+jZK8VIHYc6DGTDS4tkcSCxzMOkZQXqlh0+EsnXbU+ifSD3LIWUeogF
	 +GS8aADG3v6nHxddPrVKE7ncJ0WDnL59cune07r8EuAtXBL671vzomXwizXBo2F2PwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IsHy7T84;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51865606A68D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 10:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51865606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IsHy7T84
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so453232f8f.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 02:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796897419; x=1797502219; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RTYM7a3atQtYl0hSXPLLSDl2eLjGAiLb6xNrzGfQSj8=;
        b=IsHy7T840YursS1dSUFh3PeLw6rGBNFrYUbJWFSHzhIgwn/1ARA3KHV+W0OjMSlRQ8
         dk4p04/fAGfQW8nSoZJWHQ8gM8BVx2S51Hjjd/u6P1rfzH03v9LwaUcHL1tLPPXJP6lr
         i50eosHD83UPkTu/REBNGarvohXVZTkfGrDJgItcmsx6fu/0ow9zTiGC2mHR6erXPyDa
         zeuAct89jMVdd72eqrwe9phg1tKAC/sDbMDO066TBckzVltKKeXlZEix2xGwiAfIYnyZ
         NYGdsi2C4nfmwbrjZRw3RVlEcdJyCMq/TfFRGlIwOEcU6d02WsNqrFIUlYSHgZcSLYVI
         7GbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897419; x=1797502219;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTYM7a3atQtYl0hSXPLLSDl2eLjGAiLb6xNrzGfQSj8=;
        b=PtnaSKVMG3FIbsrXI1amh8Mu9OqA29qJGO4C7FpIHuOEsbTShjhMvNX6utKhyU4Y3a
         HnlT7GoXi5WxxquNemoIF1OyqMnXq3i02liuOFac73zYCzzIyOE5zWqRZecybq/C5qqx
         7+FpAMi3qY1oRIFmuXD9lUUKmIzjCrbdoe3BHM5NtXkO7wljgXlQXueGV/8TTpTwvEFD
         3rRbgogP7iE6Gd+Y2p2RZc+8vJCZhVbNFWhI2btiLqf+WWM6W/guCKK3PJ3cmfLJWY4+
         z1MRuUUVqUvIgT8Y3ogor8sBl+WEMR9JoX+1aMRyrcPSy03+n81ZHky8tYsxvG6Y7ulX
         RCuA==
X-Forwarded-Encrypted: i=1; AL+hErGmi+nvjPLlYyzqNgUVRFpXGQZRkeyUJbnUTug+qWwc2wWJlFFll/MCRVqjz8tqq5RXKEOk59AVYYcBtyT0@vger.kernel.org
X-Gm-Message-State: APuU4Z/m/MnR9PaKB8BYm+q03oewSBag5ZYjaZ5z1GsbUXvuyVoiHAk/
	p2gwXJEALw6oDeTSErftpz50DejMSdZPeT/eND0uZAytwEqC+J/7TYlQJRYjvGY7np4=
X-Gm-Gg: AZFdTZeQJWBGp+QQyMT+C+4aEmAbUe3OBj4soW9K1kf97aucasH/buud/A/RGiItqXu
	he6a6gua8N4hw1IPefMDTedVdNH7T2qAwM5kN5gYUTfuopdAsx1b3ybfSzFcH0QdxAc2gelp2fg
	nc/VtXd3JjsWNnjwyQEsmHYmjZGP5nE/j7oZ6b3/7iYvk7830PnRGhN+SiEWnnzj7VHXVc3SRgM
	R2jBTMtCZv8Z4p5gdKaSW5wikIlK+/Di5vtvr5rVJ+cfwDhqQ3lbd2SWupNDfEj3zcvbJSsCl1F
	Mr/R/10Z6BRFanGTWEoaghpuTSD8kB8cBNaDzy4EDSQhUbBMrLAOOERN7A8XTWUtLQxamkqCAxK
	8p9nsxBpWrHZWsZw0ZvWZXXZko+Srcgr0+IbR0QyM62OyYuuId9Pi41sVD4KsoM0CICuGPHNlQb
	4e3QEvXuLyNh5vvZIl6yCdCQrx8zB+E67ulrWy0k9kv9a09ceLIRFuDEF4/0ttQMpsuDoxZAaLw
	1C/HWC1kOYeBGo5iOy/OcOfK0Ue/vLi1wekgfzPpTtopFKAYSKZrJnNX9shhr+0BzQJwi3HP/ty
	7iUAKZjXkEfe5AyhoZ2O
X-Received: by 2002:a05:600c:6216:b0:4bc:237b:f2aa with SMTP id 5b1f17b1804b1-4bc237bf432mr7688825e9.11.1796897418665;
        Thu, 10 Dec 2026 02:10:18 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a00f463sm52997575e9.4.2026.12.10.02.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:10:18 -0800 (PST)
Date: Thu, 10 Dec 2026 11:10:16 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
	kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
Message-ID: <axp6iFnyFgADDT9J@pathway>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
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
In-Reply-To: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>

On Wed 2026-12-09 16:26:48, Chris Down wrote:
> Since commit c83a20662dd0 ("proc: Add nbcon support for
> /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
> console, but the table in proc.rst was never updated. Let's do so.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Looks good to me:

Reviewed-by: Petr Mladek <pmladek@suse.com>

Best Regards,
Petr
