Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798882243;
	b=qB5D60sL9yH+XIxtApz8S/4kGU28Fu/LjBpuiSjwVt6RqlsVDz+D0O0y0Mbb8CdlgZb2
	 KqzqyAILRSMZOvHV7IP3QVhhPzQjsfDiqYjP3nd+SYnpjzysFFPJC5NEErIQPY50SMRUB
	 2m5xZh+zi7bOhKuWb4lg9Tf7E84qAyIu/QagLjS9tlfueiufgoMgJ0BAZb8KX3kQo8KLY
	 wpUyiL/zw+zxrwH1W8cxkAuELpSlRVjey5RXcciuQv9WtNXMOtsFIg3pYVJBzwLTQF/g4
	 90Xi+01JPAROloPci+utbhHmQ/gqkS6yYI9lm71SMKaw0+vSDsd10Dp9JTr8m4/z8Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882243;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BPI9si9tFL13fMQgI6DtR2WzkIvis0QNpCXrVd+Pjj0=;
	b=UoagqDNPEzP0oTbkhxuFg2JA7BtM7GM9mqcXa2v1Fp3NsJKL27kFT3ju6NY/8TDODQFF
	 HT8mA3JIFCmNIIfrh1Gmn1/NR2SpTaN/KouuZ5yF+WkfPOs82pXJCCC4oNjfXseoLIHwH
	 2WSiRMWF4DumvI1RInUWmMRxxcJDbhAEKFBVJvt1rwGtUDnw4G5EHA9rz194lB+dAfaHx
	 tucqwFm8vE1HcVvxQwUeoYpWJjugV/SNnUe0qO6kmwinPh9lZhgr0Srr9Ess7f074Pp8V
	 gL2A1GI+c/f0QEX/W7KetpUqT3sRM1lDcr//lvnmACP4UtuS0x2EYpgeLNwFO21JuIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6Ps3V9M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCC7606A31F;
	Sat,  2 Jan 2027 09:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6Ps3V9M
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798882243;
	b=dCNEdz2Qt2NZKdr9sYCULhC/HwfmFDjlMzB1vir5ey1EH4DA60W1p4AZXfjEUiHj+EEO
	 DTT5jKpYAzjtiNJJTjBv5rC5LJ3uj8kaJYMbhf7RJS6DoKZIZh5CN3NV2jHiUHl6s5kND
	 hQIjlEfGVfd1wdbWnp1Jih1ReLy7u0Hn6PPfG64BM202mhA9aQB3LVOPtLXnxLgY6sqRX
	 bE0pUb/9UvI7BMoVyR0jsevDk7UJElkQRJ46XhZJTsnMSIJ0tu+DXOqFitXbh1X+boZrc
	 OepB9vpJO90KzhJM716cIx/QR9EBLyNpm60ggEKljCS4p+cu3WNnnnYbtt0BZL1SPEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798882243;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BPI9si9tFL13fMQgI6DtR2WzkIvis0QNpCXrVd+Pjj0=;
	b=HpGHXeZ98yZCbLsIrThR8YdEaNomyfVun7BEjn6TJazSFye2xcdL/soMGpPEgHSw0OuH
	 HhRXbhbPj32It3LRiyh3RtDQ/rLbbnm1wF7UvS428IoA5zT2TMQtAcHK/QkanYoEA7jCO
	 aZcG3Kq5EKWd9r0dGDHXVhNvxo+Hh0F8L/Yp63p7uCXioOr7TUDQt4OyB+GDvUZAyOLrB
	 SsgO356dc4XLdCo7u30lT3FLGSbriYT6wbL9cBVxyjVURPo3gwBuPh8wm5UyR4Ul3aUro
	 a5upMYUFlz5tWpUSvOaJGYlWZqR23pRAmY4mSUmS0bzqml2B6XKjKlVIVOuSQd0LF+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B8A1B1F000C4;
	Sat,  2 Jan 2027 09:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798882243;
	bh=BPI9si9tFL13fMQgI6DtR2WzkIvis0QNpCXrVd+Pjj0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=f6Ps3V9MQRm+bQ7dmoYa4mmPLq2AXf63AOCwXgJzutJkrc9XZVKt+FYmIxdBGo66M
	 GdCrMO5qyKT8qTguF5JAS1siW1kpD0G1E/Ipc/NzMi45tRRFlQb14qVOnOu6AAlSw9
	 gKSrQVWEphizGS9d+Ik4zoZZ7PjZj08igV9OyERmi1juG9BbIk6HNNYqJxAp2KcN8N
	 dSxKO9/CoL73xVFIgThvQkxLqEn+OhjgW/xvi4TQZUQ727oPEsvCjm+hbzerEdTwI0
	 fZVjcYZOo2vFCS1WI0IyKeGBNmyhh4lYzCJUWNwihKqggYAuH/Q22AHt6wPZGDXcQS
	 bl+3k3XMfbU7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 19E8B5950D;
	Sat,  2 Jan 2027 09:30:42 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 04:30:05 -0500
Subject: [PATCH] selftests/proc: test EOF, pread(), and write() on
 /proc/self/wchan
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-selftests-proc-wchan-v1-1-d23a0151859b@mailum.com>
X-B4-Tracking: v=1; b=H4sIAJzDOGsC/x2MwQqDQAwFf0VybiAGpNRfEQ+Lvm0DZZWNaEH23
 117HJiZkxzZ4NQ3J2Xs5rakCu2joekT0htsc2VS0ae0ouz4xg2+Oa95mfi4LYZ2KkG6V4igmq4
 Z0X7/7TCWcgHOob3GZgAAAA==
X-Change-ID: 20270102-selftests-proc-wchan-e2520a059afe
To: Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798882241; l=1500;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=RSvwOgYMYjMelyiDGWMVAgjM+YNwftaJCQ366RDIjnw=;
 b=h0sXs//XarWJkVlGHRNiM4ewnOqz8yBXEirQvJ4B10gLy9bN52QkQai2ULLYuu+mFxdgYHXSr
 c6O0jnFJ5iNA1WKnk5bNTHJ3qlJoMCdEfoTs5hvZ0Bxzhq+DXYCO6oQ
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit

From: Joseph Morse <still_@mailum.com>

Make proc-self-wchan check that reading past the first byte hits EOF,
pread() works at offsets 0 and 1, and writing to the read-only fd fails
instead of stopping after a single read().

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 tools/testing/selftests/proc/proc-self-wchan.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tools/testing/selftests/proc/proc-self-wchan.c b/tools/testing/selftests/proc/proc-self-wchan.c
index b467b98a457d4809095eb0b8c967d24bc80b0538..ceeb45fd4c1730421c4465babd39f0e2be841bfa 100644
--- a/tools/testing/selftests/proc/proc-self-wchan.c
+++ b/tools/testing/selftests/proc/proc-self-wchan.c
@@ -13,6 +13,7 @@
  * ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
  * OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
  */
+#define _XOPEN_SOURCE 500
 #include <sys/types.h>
 #include <sys/stat.h>
 #include <fcntl.h>
@@ -36,5 +37,18 @@ int main(void)
 		return 1;
 	if (buf[0] != '0')
 		return 1;
+	if (read(fd, buf, sizeof(buf)) != 0)
+		return 1;
+
+	if (pread(fd, buf, sizeof(buf), 1) != 0)
+		return 1;
+	buf[0] = '\0';
+	if (pread(fd, buf, sizeof(buf), 0) != 1 || buf[0] != '0')
+		return 1;
+
+	if (write(fd, "0", 1) != -1 || errno != EBADF)
+		return 1;
+
+	close(fd);
 	return 0;
 }

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-selftests-proc-wchan-e2520a059afe

Abra cadabra,
-- 
Joseph Morse <still_@mailum.com>


