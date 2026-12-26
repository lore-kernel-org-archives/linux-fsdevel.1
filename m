Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283425;
	b=p3DKXYp+x35oLyNj+bgk/CRzAK/Bcr8lnn9fdRG7vvM8secYSn3Ptyg7s83hCVVzVRoB
	 mjqWiPkNCcvXgWI/+bmlWmI4fBupkkyq3YmAUgIECsybdEVdMf5e06DBjiS5NcTfzMWxB
	 O5odprPwR9NAdAWIivkKpk0YAp6qdKGWlzFjlBHA7CTiaG4vzJjtIIlnEnVTLMS+t1JUd
	 +dGdyrWJP3nbUAcAIoiTjZR/NQVHM8C5uJAUCYaNeQ2eb+ee5KQUrCSef8uL1LOsN8sX2
	 fNju18AwFz217UDL8oejl2Lu9IPUWqY73ozUG3/TrsHdpCbzfxrwfLb6bS4LCrCk62A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
	b=uMWiZ9HgJBsg0etbGPye3wKYLk/ZjBwGtzxj9glxbu7Ue2ypycNpf9cLYKfJhhl9k7kE
	 dVWTHRd41Ar8E1M+qX2WnErncA61TqozMDdiEJXs1H6xVfTeKaczuq+mGk9qL2UMCBYRh
	 KMbSPvm9G7/3ih2h9pKBWmk2dLFRllsZIMQ6/Oa44aOpABaxux3GpIkWv/CxluYtsAPfk
	 wFsFesaKf0LG13Z8uzwASkiyELQGNlWmSGpkj+y0bv6f80+IWsqHrwxEkdufWkrW30c27
	 FK5Xe4PSO5TQXJJEZnKTVZyqN46rgj8E77MysvEG3nxCgsN6omIUoWzofL6gjAJIyAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=EVFrcNL0;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D60A606A320
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 11:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D60A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=EVFrcNL0
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso3422897a12.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 03:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798283417; x=1798888217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
        b=EVFrcNL0hnWZ1OJ5nL3Yg6fx60DiZHii0SWpTqTMs6BDjxBX0eHjHV6GYQEDGblYKy
         mcA/AKvoDZkIK9LZP/Gki6YgxGG6JelgEX4UZ0pDp+88oep8vD6cWEvLnq8VREtFwNI2
         fssI/Nsx4WtKVtpHOoAtsY3EqlnY7Zpem4lNk1zydoYTGZXGcs7QnvRm3x6goaUN/BnR
         u0WSHot/0VxJrifMeAERJUDqD5ZpoP+jyOnFTt0qArixpDdk6oS10AHhXZM7LboL43vS
         tYKNPVCdcgiGEUbwfBsjmUwnMWXBKdNZJWqIXo1AHMEtY0fFVUVPlvFQWBkYC05RP0am
         7sVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798283417; x=1798888217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
        b=Y8H1SDZ9eTsLPhMsqfgStqVDUslXHBCP8XMA8iRdrFmUxVvP8iFiC5FXodz0XGptGU
         jK+ZTxKO/8eMrkvsAzYjbgpv6YXCQFw1j54Aohj1UgIV5qB8CwPN/xdFOsHMwG/wUoni
         OHZYbJRsslRQQSOfStz8mezAVT6tej1pbOishWK6nbAyJtSfldyVhdr7dn5dT6f3phPa
         8h3T0ilgQUPc7eNLZd3bgOfsAfzDOzrEY6kboKIYsS0uXOm80WJuYdMZSmJNLtAV110E
         wMJvypzILFi4ADbnAmDQMiYKARAnolrORZbDLVAAKixA5AS9nmKehc+PmPx+s04T2JYX
         SlLw==
X-Forwarded-Encrypted: i=1; AL+hErEBj49TRm8vnmpKwcklf6qbdZwdlosk/wueN4nYbS4edJkztyYiXZ9CyoaVoVoKr2n16SGa9P5rPKvp1Nmv@vger.kernel.org
X-Gm-Message-State: AB4q+uFeBtCaAfDcocidtGTQUTMi0SOw0Iv6lJJqMltBXPKfSDRUKRiQ
	hmdv7jyznFzU4apXwyy7lNHxSoV/H7GcjuhktV8P8q9Hmk9GkIvcz+tjAKmPRyc/Krk=
X-Gm-Gg: AZFdTZf+YPHwfFrKU7FGI7jSrbmRzFxG6uGTOqi0iM0umiCmU7CcbsnPtv3EjCVPore
	MrGawJVz54qRO3aVenS3Yw//aqlWgnmyNBFKkq8ENM5sf3etyTK05/1ZmnVtUKCKiieGfExTgjv
	0gEafbPyZjgNhpVZe4opkqq/CUWAx2QL2QNaiUFiB+h/tbdX4vurMEpuSxvoJPBKji2kVaJardI
	aSlY3xtQvK3sAMTQWl27rd2OEEJ38+hEGhcOhYancMrAFkTtQOz1+BCRSOxnisSUH8nNKsXtDFB
	wne4/zYqoxfkvjQtYY51DhYH9Qt+7qwT/OO2/V0muwvQMhHprZNhCA3KTOQQ6B6GR+UIfYCu/1s
	QtoM8PKCtU14xKwlp2g3z3Jf6earbU0ELBMKSjXjZvRsxzxcGqDFQu0k+cTnaOZP2EtdDKUVQlh
	ZgHst6LDUOa994KstpJiEO+WWL1tfBzdNaoBV2AyxuTd8bZnzeFUxP/NTtUc01TGvzpV/FaObPq
	8cA386oYyDzvnFYwKHZXqsBceIEkO8gAuHzGc0KnbsjdG83sxeba2ZheqJpS6zHz0p9+WZhMXkG
	tqXQnqQ5PfhdKJZ9Kcm9zOr8zlBlyN3/Dh0dV6bKJRRAxM8a5aZH9o0tqYKUiXdNoFtY35E1c5w
	IljOjim49yeetUA37P3ssejXw/7NTmmaWWPyxFMIssgwhWQRITQ5lfdebloTW0z6cnoW5wJ7lHs
	MY5RaR
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id 4fb4d7f45d1cf-6d30083c55amr7074335a12.40.1798283416837;
        Sat, 26 Dec 2026 03:10:16 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm16562033b3a.26.2026.12.26.03.10.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 03:10:15 -0800 (PST)
Message-ID: <bc20bce1-33da-43ec-819d-051b5b2ec79a@clyso.com>
Date: Sat, 26 Dec 2026 12:10:07 +0100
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
Subject: Re: [6/11] cachefiles: record on disk that the backing file got a
 hole
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-6-583240f65562@clyso.com>
 <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
 <69879eb5-ab69-407f-a128-a84eea71c4d8@clyso.com>
 <1a3a1125-60fe-48c3-ac69-cb22506bf455@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1a3a1125-60fe-48c3-ac69-cb22506bf455@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/26/26 10:00 AM, Markus Elfring wrote:
>>> Would you become interested to apply a macro call like “scoped_guard(mutex, &object->size_lock)”?
>>> https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253
>>>
>>
>> I'd rather keep it as it is.  cachefiles_prepare_to_write() has a single
>> exit, so there is no unlock path that a guard would save, and the
>> memalloc_nofs_save()/memalloc_nofs_restore() pair around the mutex stays
>> open-coded either way.  fs/cachefiles and fs/netfs don't use guard() or
>> scoped_guard() anywhere today, and the other four users of size_lock
>> take it with mutex_lock()/mutex_unlock(); a fix that is meant for stable
>> shouldn't be the place to start a different style.
> 
> I hope that development interests can grow also for further applications
> of scope-based resource management.
> 

Sure, possibly this could be fixed in a patch followed in late future.

Thanks
- Xiubo

> Regards,
> Markus

