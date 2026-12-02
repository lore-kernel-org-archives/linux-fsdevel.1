Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183370;
	b=PyzpuXLXw3LuwBZ1sDccwRrvD+yiR9bPTWU4jzWb1BbydtSJ+Mr2sLkx8gqwCEUW1kac
	 eJ7/XcdIOEOZfIrkjZ+AJSFSFJawevEkk+bTx83Xi5ULJaNBQV7EdgTlNA4XmlqLyhJXc
	 bxF2s5R8/vHiYUyth+uYaSTvDOl3J5c5tdfHHV7IxT5xBoshsrfFUbXFbr4bYQlnhPEsz
	 1VentrgjiDiXXvu5YSM+3oXQl8INlM91N7HWdK0JNfYgsS/UCPbDZyxZeYBO5e9/S+U/V
	 aNv0cL13wMK4et7l4QMpIgz0JgCJdX5lSCQG92mqdJ8nWMZ+pPCXeg5bTpvOJ8eNZKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
	b=f2ZOJ7Hgj/EOzqAdcER551WPEaiP64aoCmgEiKtjv6Rc5AkfmoCOUCm+2XiiwBOmwejp
	 cc2V9PGUhDX49rl7XMRQ7TH/vJ41J/2b6B1m6Pw2FQa4TZANlxgUE8zg4VX7t5aev0UJH
	 fWT6RLBHApX3qL0sFKw+ceoVJghSvFQacXkzbgpab54talmVrYcqUlrEKWZ+/2KNChBSL
	 2XJPLNf/V1H/5mKhRs7uv0M/nMH5QKvXOLmAD6F91BZVo0yThS8gTMusVYyCw8BffzRQ1
	 o2pYOWhvFHFM7Q2S1uREjY86FNhywb0vH8FAnZOCtUHf6VWnYYpTh5lCQDGzCQ2p8lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904C8606A32C
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 03:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904C8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso4617391a12.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 19:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183370; cv=none;
        d=google.com; s=arc-20260327;
        b=Kakpafk8oDfWFA7hnog6O1uGYUMA5yRJIPCVi5nujHEaVEQtyBOzdBJ7ANby7h67RQ
         mHzfXTZw0vREl4lBA9lgsQ3PQnBUqb4vuzwHmdJJYn2sORvArTD6WiMt+4iE+tK+UMvh
         MZKSDQpM8t0ouy/EOOM/p89hoxw2CcAAOmTAsHI5xpdBUwWPV2RoD+yG1dfved/158fR
         /33RVa+GEfjxerKjkBKkKE5ZAjGndrKNsD1/QB5kHxW+9ONIHcNHPFrK3TeX1+NQgR6l
         nqytDx51n3oyoIygrGscZeaJUunfLM4isPXPGAiX+Mzcx1xEBTGL3otGby9L2nyomOqN
         QbnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        fh=Jb8zszfkVWeDSUMA/3pCWALqu36qkXx/H5K7sfDH1Ug=;
        b=PKl8gv6nCdoTUQ6Rtci1pDdE+lCgtc0jt+qCWhPeTE8f/STDMu6xHZ8vpuUmoHjEYN
         tBI4Onm6+c0mhJVlLZtGYkK72bUd7Eb706iqwcIJBEY9rFg2r4C4mA+TnnmKFkyY0DwW
         kQVhAVpnvp/+cEx5amooAWK6Zpx5gWSMXLlPJQK984bmVIltpLLMvnZ2yFVJnS50RGL7
         OkYtrDA28wXj+2lv3hCcj8i9ETuc6hOqBjSRtdlDnmFpgLG+vIaQ/0x1WuxikUSt1s8H
         /fpjvKkpePhPQHaGQ1j38bhOTS5qccR5/6yKznhjOSJ6eQ4IzrfrZHpcXzc/YSRRj7SN
         q/ow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183370; x=1796788170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=Kbti9Ie1utI7+hkLwTmrtVdTNwjYnznrPdTe669C01pYyyvJwoZldN1C+1D+vn4dOo
         5TKl/DEAK7Z9Y8YRG3nDInD7ZJKhZhAaPy/5bN8tCSNW3gAHlL9NLbHfNykY2qbK1yiM
         kuOXo+VE7T3t1o+mkaGY3zyBKefP8/C6IixI8UsrF4UFE1+DOgKLIqGgugRI7RsRflHS
         XCcefFeTop80zuJ7K6nep3r8ek4APAY9QN8A2YUwQno/xWb9ggx6C0M4aXPJc9NLQORs
         PxY1JX24wJwblaGO42nSedFr8pH9ygd0rmvBqat86A0gtW4RLfpzOsyvhM4UaD1q+K6P
         Ob+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183370; x=1796788170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=jrzck/XZToZ4s9BS6dpjAebncwNWwDbY6pwPooNx+pfGkbIU4+jfXs/XDWXnfRfGxN
         0GRqnyIbJvIvkMKvDlXuJPrMTOo8gBL8FCCXnVPzm6vEziaTJIeAXR2lymIWiaEFTLc8
         VvtzTmgogkhBE8VY0//7SOGStuMMjr6m9N14JQnV5QY6zde68SzP8cW9LZ1PF/TG3Yar
         BPvAs3HQ9daTWplk/XjbNHwhS+SZ2EwUT1sTNqj3CHI7wH8DHfUkkiF7itL3PpEqrXQj
         ONL9Xu6gfYymFNxv6p677UluhrsHbsIzE6ddkkSVLC8yBRPVPtSKttClkyZSDO3ySOvu
         /xJQ==
X-Forwarded-Encrypted: i=1; AL+hErGSjlVhIMkSzZj68O658khA2eO0M0hhJidHoAZ3BZYB+DmsdLVOd2jiIW4aCBQeZNAj5EmuYKg7aiP9FEKw@vger.kernel.org
X-Gm-Message-State: APuU4Z+U435DgXeLgFsoTJ+nH+jCHIdN6y6wAwVyVlR6r/NX98lFMf5g
	AJ8r+2ZCKGZCb0knXYYopPpRWOIDS969AbLdm/qGQ17kCkh4zcqmzxMLGvzSEH26p+1bkMMnMrX
	8PXUXZCJO8J65E6ChOLDUzACVVCMxH42DX4bv6RqB
X-Gm-Gg: AZFdTZceAkC3XK0XX3ybLi1/tjJQQyhaOYifnx9/egDodt0kjQpQNk8tb0BskOrgNCw
	A44iKtC6ve7EchxJ7+7Ghf6eDfcHTVrV4fwrwM9QgP/dX7a9v5aTLYIICwm1b9aC5VdaYnsdrLn
	Pea6gh+gSInawklq6YXHT+Kmhqk8R0+TwZnbB60AM7AwYJ/C7i4x2w9GdozZjGz+1oLMVnNTbZ8
	KCLPO2sNKuGLshkUVsT6O4MSBCErI5JyvVtSwr+kxHhAbDG7Y+b8vA6i2ytNHkTQZkq5porSYDI
	B4EQUQ+4jWjCvGf5SKkztx4MaHVHHlnSl26bTcj8sBCYWVT5ONImOh/pUUAcg44avZRxOvnp3Kt
	2Ogq6XZxpN5gMUIJHKFfauKaQ+eFuKINtaHBnBvbTwr01WF89QDwc11ybW/UUlJAyhf8+
X-Received: by 2002:a17:90b:1801:b0:3b0:9984:18c9 with SMTP id
 98e67ed59e1d1-3b41c8e16efmr37426913a91.11.1796183369704; Tue, 01 Dec 2026
 19:49:29 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org> <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:49:16 -0500
X-Gm-Features: Aa3M54rT2qnYy7emnbXES_ZTDWJYVOtMkgXZQVmc4-TDaeotIlxuH4o_hlxcR7w
Message-ID: <CAHC9VhRdwy2jBUMhBirO9PocVdD2Xm0d7fwUphxn1be4k5ESkw@mail.gmail.com>
Subject: Re: [PATCH v2 08/11] selinux: convert VMA flag tests to use vma_flags_t
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Leon Romanovsky <leon@kernel.org>, 
	SJ Park <sj@kernel.org>, Rakie Kim <rakie.kim@sk.com>, David Rientjes <rientjes@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, John Johansen <john.johansen@canonical.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, Fan Wu <wufan@kernel.org>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, damon@lists.linux.dev, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	linux-integrity@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:11=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
>
> Replace use of the legacy vm_flags_t flags with vma_flags_t values in the
> SELinux mmap backing file and mprotect LSM hooks.
>
> No functional change intended.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
>  security/selinux/hooks.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

As it doesn't appear this has been picked up yet (?), I've gone ahead
and merged this patch into selinux/dev.  If you would prefer this to
go up via some other means let me know so I can drop it.

--=20
paul-moore.com
