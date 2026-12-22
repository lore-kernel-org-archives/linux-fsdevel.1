Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908297;
	b=I5R1rHTwM9iSaPJ6TFJBWU1C7Rz/G4jmiDQyddFVxF1HFxdbIyjHvRh1Q+jMEvXADdJi
	 lQdZplZAhM2f4YEKOEgSFPYBvcwHhzqXd9KjY131gRFko9Y57c76yHrFFjlglsdonfm4t
	 QtInkpTGYVfikGi/BpP2Bz7CWXbAzDEFtKK8Ho0NFqetPEAVIaVR3sMPr7c9dQSiS6Rj+
	 OF5DVI8oXG+CeujFNOhOB1xI0qqbdEHT+WJcWv0SqThjbE+8TKY/zeAWH4qLAGVNrqkDK
	 hOhTNYs+YiY61X97kRCuWLlTl6ewJU9//gq9pFDYHSfaHgFKjUvPke9uzsl9WNxOu3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908297;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=jb9i0dTMBuyV+l91EuUssqQ3kUtzsUJmcPJVi0NxeQo=;
	b=ejJS3xMH434uKjZS1Qy+bl1U6Pk1Bte671eVQa9IXCky8J5CSAPZz3L+H3XASKJf8Dbo
	 XxsDuuJmP/P58UppNP0kPlyQLZ00dsLrYi4KJ4dOhT1K+rINZgm/nNb3qioePrZy8Ksnp
	 tUW8LojZZLZ1DY+Nsv1y3JwbAKlMhed4I7TjcMYOYoK5UedO6E/fsAtleN9j1ZFZmnC1n
	 w0sX8zQoFYtwZ3Oom+1/b2sxxVoQC0jOjjrV4J42cO5aXhQeJ5sDvZvQDDCsMhaQdu2Up
	 0d+GlmKUdsUECwUvBRUWHreNWJpPuyepswl2Im/YSyvvecg+oFZtE3Vl5tfsUp8PyOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5884A606A333
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 02:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5884A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADHJkA85ylrkXuSAA--.22430S5;
	Tue, 22 Dec 2026 10:58:07 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Jan Kara <jack@suse.cz>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] fserror: add smp_mb() before wake_up_var(&sb->s_pending_errors)
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806016.1290947.6041504902999330611@otcaix.iscas.ac.cn>
In-Reply-To: <sajm25v5te7puqa5yk6y23pq6xrcqule3ngy3gxrntjrr3teac@xqjbor7au5kp>
References: <179782946959.3834726.14156964067791906311@otcaix.iscas.ac.cn> <sajm25v5te7puqa5yk6y23pq6xrcqule3ngy3gxrntjrr3teac@xqjbor7au5kp>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowADHJkA85ylrkXuSAA--.22430S5
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOn7k0a2IF6FyUM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2048vs2IY020E87I2jVAFwI0_JrWl82xGYIkIc2x26xkF7I0E14v26r1I6r4UM28lY4IE
	w2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84
	ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4U
	M28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxV
	AIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE
	14v26r106r15McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2
	IY64vIr41lc2xSY4AK67AK6r4UMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j
	6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7
	AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26ryj6F1UMIIF0xvE
	2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2
	KfnxnUUI43ZEXa7IU8Z0ePUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Hi Jan,

Thanks for the review. While preparing v2 I noticed my report was based
on an older tree and mainline already contains the fix in commit
bb36adfe5fad ("fserror: fully order the last pending error decrement").

Please disregard my duplicate patch.

Regards,
Yang Wang

