Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986345;
	b=zYzz2tE9J9lrFZo+PHe9a1BMU335suTLS0rPULDptw9rF97ro3aL3eBMvK9avM6LnhY9
	 KHSZjRWkxHJW2aqE1dd66VmlIyceOyzlnU62tddkvYGQ25d4xcjv9USnOCr9BGcMJJHR5
	 j0c1WL7DMAnyVk1AEp6uc1NmCtHGW5sqH+YQeUmpVmAWM/6yZSSb6rxmJguQrU5mTc9uV
	 0Ardb5wUfBRqXnDYQIPPkU5OJEq3cMfw89Jj8COkXlFZOHONHsfQlrJH8pvlpvvUYf4yE
	 eArt1P4QaCGWZaQI9GedtkghXPE1et3kiQYTTE7nraMnTi75RUtE1mNreGWfa2nYZ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=mrh+Ry79eWUJ2P/p1Bnk7jbooo8A2W555ZCwx4v30W0=;
	b=JEuMG94B/3kJRfeX2hHtsNL8w+PQu9Vy8/aOo5EE5r4LFGow+8N9guRoGeWlkdFE8xmd
	 Q1QcXJ/dkN0YA6u4BqV+hbYwlYqExt9t46vxZXt6oc36spaq1rjHF/ABZLU4fMpXODKLn
	 ic3Oq2kaAcz6E1d48spPt8VbJom0vfL5vENXmSfPohYyY9l7NHLnsMpg0Gk+1wNTY0YHj
	 Z/Xq3CTEckRrk2llN3M8LeikqtknhESRjVUnaz37Vvdb/bMY2F9vUMO9FcQNjFNtqWSHE
	 O+NjdN6gtEi47wMopC+hn4xYcRIqMt/ld9C6o5ZQBM1QfNlcEESrMQvSrchQnHKGlVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hJ1V0dRI;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C19606A32E
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 10:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C19606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hJ1V0dRI
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so3874135e9.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 02:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796986343; x=1797591143; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mrh+Ry79eWUJ2P/p1Bnk7jbooo8A2W555ZCwx4v30W0=;
        b=hJ1V0dRIGbsPXCp3+n5azdM72xM1du0Bmt94IpAXok63g94SbwyIhFy2HMxzmhxpDt
         6OwPXV0cVBtFn/2dx24niPEstK6w4+Bihu9B7M1B1qNpO0WPDzZlviUZmVh25e9ETKhY
         caWT/Jwyc7lR56JiBMOGv9CIxFXL3NGXwpdoF8cQyWibLk9K9Ix8rSjTug+D7iZCKTOo
         cAXObPA7siPRKRaoJdnoRM/cS9VdY9Qxi2Xw3BhDJmkcgXvwPPt1B12koY2Bd8Q4L4YF
         TypSQ7EbtzjkSmLyOVWNxKNX/pzMs1hcIusdTZ0v1RR5i6/p2/IpVgC9lYLSB+5kPzv1
         2hYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986343; x=1797591143;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mrh+Ry79eWUJ2P/p1Bnk7jbooo8A2W555ZCwx4v30W0=;
        b=wMOFJ4OJ+GYr8T04AM3NpYSVVGJYLGGKHHUfZs69qQDUvU41x93Rbo9gj5m85D4HtU
         Z60ptxd56iZ3FUSFgCuw+mg8LC8jY+NXCjvUMQlF9np23gTvAGlDgeUjPPCXUnHHJIPZ
         aiVNMK2UMAhV4KssJ6J635x6EDfM1sVH5ntR6dCzNHbL7QFgYy4FvjO0W4VPy1soLbZa
         W2Au0+/Y5/LDzn9lwrCLwnY7c8bH3s5qZiV7VjfwL5vk/l3HTdiKX71tbJr9SAeO2UYD
         LLJ6TK5ClWk8LN1GIab3tW5bKsSEQJmJvehfFHshBm+Z1bUG5KJM9nFmYz0qV9xHV5+H
         vPAA==
X-Forwarded-Encrypted: i=1; AL+hErGrB7lZciwL/zAVhlcaIljZa8sqm+uUhHql7yr7aaRoFT8fyNgDNdiQ2OSeM2QqQNCo0wBRjaVyf27/p6Hm@vger.kernel.org
X-Gm-Message-State: APuU4Z/5f4KGv7b4joi9pZa5sG8sgiMjlVEs+J4KmDxtKdH84RcgHce8
	1sPSJxUsoGa+AJdul+kFezaRhLVHh9kOmWwqV/S1ylOB4rOJAHbcjM/KUkRv5ZZn8/zx
X-Gm-Gg: AZFdTZfcVjF4ScAhJPitkxHBFi7hR04dEz9jx8DwO1/RQzkDslotAFtWkJrYJj7efA8
	TGexI+SckqzhCFU75MwSykQRCa6dTARB0M0IVnjZIypNK5InzFubrpg5YOVOE7/WRmkI47egOhr
	LNpQGPTwijb/yHEqnJ0QjRpJEIhQWngWty2B4rFfwURBBE4kubJIYo03MfvuN2PHD8NncbNrDMY
	GsAxrechA/svJqq/DcBempUl+O97En8Jn5qJTx+1MeyPdbCJYrYhR5KvhjbGoWBaGI3SlVl1IMv
	Ov9UgpoKXeY3G9gnnvrWL6AFqC9D9jQi++7rtIR6SAnELko3AhaYEzXRDHZJe+yRRluqQXXA31Y
	vD9gEqdXdMC0iKSRA1dJrpAM503aflqGdkYbB5ThRa1Oxups3I/nCzqsamTdaZfYAJAJt2ZGWNK
	Ne0HoZQt9E42fq9FPWc5Eytt9RQsvJUNRh6+2Ni6bMMF8pjyzBZx6/rTnYyxajsngoPufrsPX+F
	TeMiFo24JvxYTrI/SuCWWV6zxAJlqkS4aZegp6LmBwssto/KohIm0p0G/4yxhGev8HNtyTJh00q
	IA6bhsU5WtP5w8uoRVG5pLwZf5b6st/tFV6eKt+Dp2kNQTTby0Q06qcm6FlbBZVDgqbwWWz+thS
	XzKSb2XZV
X-Received: by 2002:a05:600c:c168:b0:4bc:231e:bfa3 with SMTP id 5b1f17b1804b1-4bc27a1b873mr41666805e9.21.1796986342783;
        Fri, 11 Dec 2026 02:52:22 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm4819185f8f.10.2026.12.11.02.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:52:22 -0800 (PST)
Message-ID: <a87d1424d9dbca5cf586cafb5a24d2ea3003bc2a.camel@amutable.com>
Subject: Re: [PATCH 1/2] proc: restrict access to /proc/<pid>/timers
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Hungyu Lin <dennylin0707@gmail.com>, Christian Brauner
 <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jann Horn <jannh@google.com>,
  Alexey Dobriyan <adobriyan@gmail.com>, Oleg Nesterov <oleg@redhat.com>,
 Thomas Gleixner <tglx@kernel.org>, Jan Kara	 <jack@suse.cz>, Paul Moore
 <paul@paul-moore.com>, Chen Linxuan <me@black-desk.cn>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev
Date: Fri, 11 Dec 2026 11:52:20 +0100
In-Reply-To: <20261210233538.29552-2-dennylin0707@gmail.com>
References: <20261210233538.29552-1-dennylin0707@gmail.com>
	 <20261210233538.29552-2-dennylin0707@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 23:35 +0000, Hungyu Lin wrote:
> /proc/<pid>/timers is mode 0444. For each POSIX timer of the task it
> prints the sigev_value as a raw pointer.
>=20
> glibc passes a pointer to a struct it allocated with malloc() as the
> sigev_value of a SIGEV_THREAD timer. So any user can read heap
> addresses
> of tasks that belong to other users. The heap is also shown in
> /proc/<pid>/maps, but that file can only be read after a ptrace
> access
> check.
>=20
> Commit ba3edf1f770e ("proc: show si_ptr in /proc/<pid>/timers without
> hashing") already asked whether the file should be readable by
> everybody.
>=20
> Make it readable by the owner of the task only.

Hey Hungyu,

>=20
> Fixes: 57b8015e07a7 ("posix-timers: Show sigevent info in proc file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>

Please CC criu@lists.linux.dev lists too, if CONFIG_CHECKPOINT_RESTORE
uAPIs are affected, because changes like this can break things.
Especially, if you also want to land it to stable ;-)

On my side, I did a quick verification that:
./test/zdtm.py run -t zdtm/static/timers --user -f h --rootless

still works for me with this applied. So:

Tested-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/proc/base.c | 2 +-
> =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/fs/proc/base.c b/fs/proc/base.c
> index dc3c58478116..91cf64730b15 100644
> --- a/fs/proc/base.c
> +++ b/fs/proc/base.c
> @@ -3555,7 +3555,7 @@ static const struct pid_entry tgid_base_stuff[]
> =3D {
> =C2=A0	REG("setgroups",=C2=A0 S_IRUGO|S_IWUSR,
> proc_setgroups_operations),
> =C2=A0#endif
> =C2=A0#if defined(CONFIG_CHECKPOINT_RESTORE) &&
> defined(CONFIG_POSIX_TIMERS)
> -	REG("timers",	=C2=A0 S_IRUGO, proc_timers_operations),
> +	REG("timers",	=C2=A0 S_IRUSR, proc_timers_operations),
> =C2=A0#endif
> =C2=A0	REG("timerslack_ns", S_IRUGO|S_IWUGO,
> proc_pid_set_timerslack_ns_operations),
> =C2=A0#ifdef CONFIG_LIVEPATCH
