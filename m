Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266509;
	b=gHrOPyMyjSFtRLpz5qr/dB8WIcJSsiFOsE1lUklJxxoBJ2YrxyR0KjHiQl1GWJ7/m34F
	 eyChG5ZpZS0ZQt/IvMHnxaSLxRxOrYqnyy5HRO3AbhSP4gawSZoqxq592cW6IDAERjwtg
	 I+L21e6wqMk3pg+NbGbBpw0kmJB3eTWPNGxft/g5CDk5731UM/kCJnMc9PxGmmhofOi8F
	 b1M5FCE6emS2uUHjflvUTEcxktFiQJmKNsLAb0AD4YmZASdr/KbcwihU50kCStikdcVim
	 s2OjAPL/m7aZPBy+ZQihaLQ5IlFXlmB4WXN5lVd3MCxrz+VqW5KHz6Aczf9cR8Or4dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZqhNuV2RxnjSaAw5l8Ang+bMliew8hGFG38pZOMK5/Q=;
	b=d5J9bW8HrDXZIHxnvHxgv0ObDhfasKkak0ObPjOS8/C7vzlEqxEpKVSUaoMFH4JS61v1
	 1aQsvrSClTKWkkq6ZLE+05+9mLL9sdeKgz87ilqaowDbu25EMc25L77aj/rnFL0Y65pIU
	 82BO276TOKgH1ArArsj0bIWPiqdxxeyxw7ChAzdA/iZmMqCKdJYJtRxqqRzZ6jHsoqnVq
	 PJvcqWmrLAfLBznjUMYqDcfquDYpE1MzWVkviFe2S7/xRQPhcT2flTi/psOxOx6b4OqK1
	 1kdgT3yaxyTkoj4PVCJvIqIeQs/Zf3KzTU4GuR2ATOBwQpazQbZric6tjFMuSg5WNtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KRQAT7bH;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6286C606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 16:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6286C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KRQAT7bH
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so4725609c88.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 08:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797266507; x=1797871307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZqhNuV2RxnjSaAw5l8Ang+bMliew8hGFG38pZOMK5/Q=;
        b=KRQAT7bHRQ54wLmwnuClid6BmZLYX3hCMMB2+fKaI3G+u82wuKmNSnjs0kb8/SBVDa
         ynHTK05aFVhvhdt7V/jiglHvugKW3fqOtm4JTRLQNc9AhcQHzQtlH0Ov5WvNXQGbdeW8
         g3Y01YamTn+RXhFp6ZA0+SnmJPEwYAJH7BUWz3ft6R4qKIKMlWR57KSnZqQ/0sjj2ylT
         Sp6JvlEdJkSxo8Z0lKSVgMtPSZgaFKBiPA5ERCI2cOm/ZK1HUYaGRBOmQ19l2rsMyZvf
         UtZ60RxD1tS0UnLUZGZMKUdn9mfHtigCW6l3EXvbw+pNTjw20GXpp5apKaJAksb/OquY
         TERg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266507; x=1797871307;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZqhNuV2RxnjSaAw5l8Ang+bMliew8hGFG38pZOMK5/Q=;
        b=BOejH+MRP9zVMYiJTU/HLS826nWsJMlmgYClD/CXxvFU0Jz194g6lo3duYstPLwVVn
         0aFNQgvlA8ZalH8ySdEYZVhKyTk4ymFiSgoLcjn21ZE7NKTLhvZ7IMGzUxLx6/iG/AJ/
         k5nqpCb9Q7su8udenfe/sb9z3fkqHvwF0nXBPVlAnUns8Ac9uZHmzgszwWdvRpOc0OfX
         1cP2CT0sHwNoGny9yT+3nj/Xlg1kcEUyNhMO+NsL6AzV0jJA/GE4I1PEaLelFeYy3GWS
         eto1lI6kwywvkgvGbVRuS8fXPtJEK37qBNTi8xhRSpVKLdMLLwHIpTUy0YtYWaHRIlqc
         4mcg==
X-Forwarded-Encrypted: i=1; AL+hErGe3QSkgTDOhoOfYpv0dMsbySlT6tDrs/HsMkZpC0tx/ZpzbRnMRaGARp0YquXcPYVPj3KW7ldP5CM/7OqX@vger.kernel.org
X-Gm-Message-State: APuU4Z9U3Ej2xWURk8xRXb7j8Ya4CFEQ/nEqQFo4pJoVD2wGnFR9KBMA
	4YahlI6lh1Sz1Nteqy0S+hpwiA1N9VXmu6XDbF+agKSe/iq/TnIQtSjA3Q7ggbI2AWJuRMx10PQ
	i+5yrsqY=
X-Gm-Gg: AZFdTZc8ZIXXlkT2NVMJ10BbnSTNkSFMGmXf4JiXyLaUUHIFnb6DFBLGGb8RFPYirC4
	/crnFaGlnxOQg84ofTq1CRU015I0jvpG9vsXKT/9ze+GBpMVkh+STaT2xM/1NQKMbd+y1a7p50b
	GKQajfYlBcdWCZNTG8ug0KUGXfadJlKELogEUnts0XNyeZEQ7fs9VAEErLr75v1a8ytjwjp4y6h
	AoseJIYMB+lPP9lSRo6X2xzqQrK05wlOE7RO8Zy375Ix3G6EcqtvjoPBjC8e/DSkOiOmxYoClIz
	0JG37yfQnV7MEJYzWo4lhhCx45WOqmD9MRCFBDSsTvhv2F8iUVbVarYrmsZUx8CFLHTrcFksoQy
	gKYEUQpcRtD1B4ZSkG3888MTNa/7JYuu/gx8L9W18SZDUDJA0lSSPlSs6EzBNlVnfn02XbtB43g
	pXuFAdK99IchyfOhM0lBk9myiNqOEYbgqYzvHcp/keZmNBMVbx9C7uALuGvLA2U5uRBzSVZ9iUp
	IajL6BXg89/E97m3Kqi/dOJfL5uFNJcebrBBayhRwe+pm5csKNHATV5J/dgGJFJNg12MUzG0WP1
	xnBLYSKglmoBfVKrGtvIGaFAi1o6LiJ7FJqlnqyRFtBSrlKEUDTXap8M0RRJFRKTW2Us63Yd+gs
	8czN9IDXfKuo5cHWx0SD2gMDYQPZYmLdLyga+vKbiioH73/Rl
X-Received: by 2002:a05:701b:20de:10b0:1b6:2d35:8635 with SMTP id a92af1059eb24-1b62d358833mr3819447c88.21.1797266507396;
        Mon, 14 Dec 2026 08:41:47 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b621faf433sm21839742c88.0.2026.12.14.08.41.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:41:46 -0800 (PST)
Message-ID: <4e12dab4-c007-44bd-8d5f-d5a2c56e1ba7@kernel.dk>
Date: Mon, 14 Dec 2026 09:41:45 -0700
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
Subject: Re: [PATCH 1/2] inotify: convert read to read_iter
To: Jan Kara <jack@suse.cz>
Cc: Amir Goldstein <amir73il@gmail.com>, Matt Bobrowski <matt@bobrowski.net>,
 Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org
References: <20261207-nowait-fsnotify-v1-0-9dfc0957f143@kernel.dk>
 <20261207-nowait-fsnotify-v1-1-9dfc0957f143@kernel.dk>
 <phta5npniz6ti6bdys6cimq4vmwr2iaog5j2n6h46e7wj2vjpc@i5yw5dva2tc2>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <phta5npniz6ti6bdys6cimq4vmwr2iaog5j2n6h46e7wj2vjpc@i5yw5dva2tc2>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 8:36 AM, Jan Kara wrote:
> On Mon 07-12-26 14:33:54, Jens Axboe wrote:
>> inotify reads go through ->read, which can't be told about IOCB_NOWAIT,
>> so io_uring has to hand every read of a blocking inotify fd to io-wq.
>> Convert it to read_iter, treat IOCB_NOWAIT like O_NONBLOCK, and create
>> the file with FMODE_NOWAIT.
>>
>> Cc: Jan Kara <jack@suse.cz>
>> Cc: Amir Goldstein <amir73il@gmail.com>
>> Cc: linux-fsdevel@vger.kernel.org
>> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> 
> Looks ok, just one question:
> 
>> @@ -696,12 +692,15 @@ static int do_inotify_init(int flags)
>>  	if (IS_ERR(group))
>>  		return PTR_ERR(group);
>>  
>> -	ret = anon_inode_getfd("inotify", &inotify_fops, group,
>> -				  O_RDONLY | flags);
>> -	if (ret < 0)
>> +	FD_PREPARE(fdf, O_RDONLY | flags,
>> +		   anon_inode_getfile_fmode("inotify", &inotify_fops, group,
>> +					    O_RDONLY | flags, FMODE_NOWAIT));
>> +	if (fdf->fd < 0) {
>>  		fsnotify_destroy_group(group);
>> +		return fdf->fd;
>> +	}
>>  
>> -	return ret;
>> +	return fd_publish(fdf);
> 
> Why do you use FD_PREPARE / fd_publish() scheme instead of simple FD_ADD()?

No particular reason, it'll work the same. Just saw your other reply,
sounds good, and yes making that change is obviously fine. Thanks!

-- 
Jens Axboe
