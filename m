Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899190;
	b=kMWISYdhNhu3hRClJqJVR9xJR0ugZBKJWCrkBkRCvP0AOR36+xTct72UsWo+winBC7sq
	 NIS1RwV5Br8IsUSAnXXkwlqZkr8tVJwvZ9UjHYz2qrR/EmrBlvZNHgJYKWqQYiZ+5BGFx
	 KiRes5Ew+oYaGaGNltcX2ScGS+QG8sZFfjxIRA6C8/Z766cAxdYdWHDhspDiYuz7b8ru4
	 vmVcVDN3E/pRPiB3XXZnG+1DspUk/qJ+ImCsvctzziwAw1l7Vc/meuKo6jDEj3UxbV7n9
	 o3RbWKGLpf6+k7BaPwd/9fNWDkv4CFn6HW/2k3hs21sRbeAC8Gz5rKVg2Nxs0anTBHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pT0mD+xmhOrYifRJR9cldnZFLudBhZ7NGcC897wW6Ic=;
	b=f9Aeifhzy49XhTUd51H9K2knlxKa6xZWuYGgeha1eDYHmJ/4GARO+7pJ2FO2QZ0VZ+eV
	 ATQKVFLe/SNvVs3JjT/7Lqjb+WXj5v8N0RckriNRTXJMqvmnrJHaKGdR38/g5AE3eg4t5
	 /gIB+AYpyn4nYHXsq1P8crLfYa/SvMSDDDiz1r8ecYhgScbts21LzJyKMa/8DmxNwLhd/
	 FhEykkv7sAW7mQpEsVAxWdNnmIX+hPq9EGH9orqzWUC8s/gpvZTaSR9T6yFTE3dt99orh
	 7D8TOQ64ZXrJVfQiq+h0XCliPPIenyMVZ+lFQLlqF9vhPY/XSLIApFjt2ply6mmCduw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQGCOzOD;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4699E606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 10:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4699E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQGCOzOD
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so18962965e9.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 02:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899189; x=1797503989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pT0mD+xmhOrYifRJR9cldnZFLudBhZ7NGcC897wW6Ic=;
        b=iQGCOzODKnLY8oeP7A6Lzi19ZOletydKO0DNqZhrQFRNvsPtY4DIb1LglY6e3md1k3
         8NobGUuBDlzmAz3iIj1smTCQyPVH/Wl2CiXQ7ezMWQ7VsmBMkHFfQAF071KU1gdfN0sl
         +otpjSPgk0GykRypQpoYSmgyZYM1gmD7TNlSK5fJlXxhrPHxflP/FcKogHLbx5xqQoqZ
         X9tTwaYQGGwlgm74TH54Czjr4dNfd0t/6f3y/QIYdpE8QQg7JyVAx8rLmTg9uHSLiLM0
         UCoXfNO7op7bjp5tywSS77ZTG7VRBM/Qx0B3KnOleS76arHNm+OTRQ/jiR58NhQhhL1S
         wbzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899189; x=1797503989;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pT0mD+xmhOrYifRJR9cldnZFLudBhZ7NGcC897wW6Ic=;
        b=w3N1eNnCkmpcDYsGqpwRncLaM4MeJmxoLJP6xw5NA+gGPFoCKh3TqaK2aKNV3m7EW5
         BgF8PyIVRdbmeyx1ph0XhRArs6zpAZHRw3nFOypMpf89EFowe3KMFcfs5zEIRAUcr/8C
         Vr22nhFW3GDcT/GL0Rn+0sLDvFSDllc858DVMUnPcJmG1OmIINIQ55WLTooP9+tTOw2E
         aRJBHwFIK/8Sa5fCTEHt103aYUiY5RJFrtLnbAt1YieeN3xnLO9vM0Pr/9mNAsT7dXnO
         MO6mKvcpHGIupOLznm2JDNmw6LojR7s+hDde+gwu/MP62FhdJpX+FWMRYMfED8ZTmjB4
         5NKg==
X-Forwarded-Encrypted: i=1; AL+hErGedTTAA40TOPDO+ALdonjZE8+crzcv1RWGmIQ/3HJNxBGvjJ0gJouzuUUXAGEthuUYf369GcXl7UQUZ3KE@vger.kernel.org
X-Gm-Message-State: APuU4Z9yyJqVXHN9paEatmLzlVAE5LmjZwVWf3yfcow7vg6Vhr8eKrLX
	TAu/Oj+pup+SUmdFLAk9d+JIWWoVEYv0w69HhdIFc+Ew9kTugYqE+DrP
X-Gm-Gg: AZFdTZeYvY841u6AbSjA+kv9t9Unb51hQ9lLEL7OOzwAPX7sq763WbRcK7NWA23ua7D
	iJfHQfDEmWCn2qTDNdv49Rls4RXQkmEFHLxvMEYmCUsiXEoGIgtoZF1aPgwSz4DoMVeJUojvAjy
	qpsfI/OmCJSaewIV5buVQ1mBtorrkgX8NpABQIwpoVyA7ii52DWXuHOY53nI/Axe6yJEdmX71BX
	56oA56VNlM4XEp18s3fWBSxxjhcglF+21rOLNclGkXCKgjnKcybuQQzNgeDstHImPySoYlIwjEa
	NUwDpmrDB79W/8Hb5aJC0bZhwn7u6OWLoJP9+zaoN8QjpMAryCvel6RYWw9KiXSvZstHEy9v36r
	GhWhYBhcx0yr3RAbm3Ig7CsNkIsa+uzGxvtfZ55sfDTln0dy5UYR1tLZV/FRk+Zx2IDvYaVbSeO
	Yq4VeR2p320QAQLsFlIr2qAIWKQ2AyEQMyknF+G6vPcl9K8OFBuvU+xyvnOyj4CNJbJqeTpUw3O
	dxjl5WHcyrHu1ibi6qGYPsM0bnv65/CS5AAmsp3/YAXdMSm2W0VfzLBhsrvhsvo/SwYNwHGmUNf
	1oukgm5f9uiNcjaTN0yQPKjrux5yVA2kuNpdIWvu1P/3ANcuHIKnHr10rFsVJEihZA==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bc0ed5d961mr105524545e9.34.1796899188556;
        Thu, 10 Dec 2026 02:39:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4c3b95sm51899235e9.10.2026.12.10.02.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:39:48 -0800 (PST)
Date: Thu, 10 Dec 2026 10:39:46 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Usama Arif <usama.arif@linux.dev>, Al Viro <viro@zeniv.linux.org.uk>,
 brauner@kernel.org, jack@suse.cz, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hawk@kernel.org,
 linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
 harry@kernel.org
Subject: Re: [PATCH 3/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <20261210103946.7ba754b2@pumpkin>
In-Reply-To: <2026121025-yield-irritable-e7ea@gregkh>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-4-usama.arif@linux.dev>
	<20261210091812.3323044b@pumpkin>
	<2026121025-yield-irritable-e7ea@gregkh>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 11:11:11 +0100
Greg KH <gregkh@linuxfoundation.org> wrote:

> On Thu, Dec 10, 2026 at 09:18:12AM +0000, David Laight wrote:
> > On Tue,  8 Dec 2026 14:23:34 -0800
> > Usama Arif <usama.arif@linux.dev> wrote:
> >   
> > > The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
> > > 64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
> > > init_on_alloc, all of it gets zeroed.  
> > 
> > The sysfs code may well zero it as well.
> >   
> > >  Most seq files are far smaller:
> > > on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
> > > closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
> > > status and cgroup files, yet nearly all of them had a 64K buffer.
> > > 
> > > Start with 4K, as kernels with 4K pages already do.  sysfs still gets
> > > PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
> > > A record that doesn't fit grows the buffer by doubling, running ->show()
> > > again for each step, and a read() of a multi-record file returns about
> > > 4K at a time.  Both already happen with 4K pages, where nothing changes.  
> > 
> > I don't think you can change that copy of PAGE_SIZE unless you also change
> > all of the other places that PAGE_SIZE is used in association with the
> > sysfs_code.
> > ISTR that sysfs_emit() relies on the same allocated buffer.
> > So the PAGE_SIZE all need changing to (say) SYSFS_BUF_SZ before the value
> > can be changed.
> > 
> > Even after changing all the snprintf() to sysfs_emit() there are a small
> > number of files in drivers that need extra changes.  
> 
> Yeah, let's not go there please.  sysfs files are tied to PAGE_SIZE
> implicitly.  Let's not change that unless there is a real problem here
> that this is causing, which I don't see happening here.

I've a local branch that changed the argument to sysfs_emit() from
'char *' to 'struct { char c; } *' to find any places where the pointer
was misused (etc).
An awful lot of changes to get a kernel to compile, but I didn't find any
misuse (apart from some crap an amdgpu).
Having spent ages doing the edits I decided not to send them!
OTOH just changing the names to sysfs_buf_t and SYSFS_BUF_SZ would make the
code clearer, even if the definitions can't actually be changed.

Someone would need to do a scripted patch to pick up all the sysctl
functions that pass their parameter to sysfs_emit() for Linus to
apply during a merge window - otherwise the 'patch kiddies' will keep
generating patches.

David

> 
> thanks,
> 
> greg k-h

