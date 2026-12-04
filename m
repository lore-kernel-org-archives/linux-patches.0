Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384119;
	b=QcaFe7qk0v20evrjZklturggnWTF8pf/FayKbKQkRkcV5pERFzDFZCJ/0i6QhJpnuSbw
	 Xpl+1vBZyLmwjMCrkHJ8bD+omk9bwJtDTYw40WpJH1HPr00T1Cwerf4swhdaitM/MAThE
	 tvGb76ALLUsdkbMrpi/nnTYfxnlU7xtjTz2hay1u7l5lsDQ2xYSZlR4nU721nr7FBHz4Q
	 USwrDaerGldKTEFGWuEh6wL6cGSN9yI8Wx+S0iHMkHSIZRajqxfBCBSAJdpJZTCcI+zCO
	 e6uL2o1SzRfMwO0pqgBKXBz9gJkl50ih1FuflVNKQBfN6LxmdQ/SB64cQOX/S453kZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384119;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n5vQjXNJCxNdm7QANznpJ+M4H2YwjqxuDIc+6EAkUzc=;
	b=4HCkGpR3NdNwieji7ab4RpHaxtMhvPijTPoSFikwmu+FGYRBp+cenFfBVTs+1ReBOmq2
	 6sHTN3e8gpj9Hd7Ua7derQB2CRstWK8meU5aXPwF1v+FH0lFV11v3zo5cQxUNfoQI2FJf
	 Kx1jaFo26SGRpOZbf7NBvaz68f9rd13T/78B8xvKwYbimSdq/8IBbHLpRIjygSZtWUwPK
	 EJv9C5QgUxdNjjQEjR25aACuhS8rQIY2hZM1ZDBYGQbbpWTtejlHb7K/qZSd2I9ZOD89c
	 A/06fYBc6Nu5owVnwlH5aCNz6iFpnV6ZEd4ka+78Oxr6zpyY63pglWXATfNvWKeCpkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RFHItuck;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07170606A32C;
	Fri,  4 Dec 2026 11:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RFHItuck
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78BF41F000C2;
	Fri,  4 Dec 2026 11:35:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384118;
	bh=n5vQjXNJCxNdm7QANznpJ+M4H2YwjqxuDIc+6EAkUzc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RFHItuck0p/JD1ExH5VzEyMPMfUWaRJWaWwI5Zxdv5ds9Ejg6uOzEa0meV38anH3Z
	 Fde6johwcbv8ZPGjLst6B/+K78h33S5eyKHMfKuXNc40DzPS1M9xRl7PYEAvyaTCq0
	 fv1/iQSTS7W1VrzpvcA81Mwhe+JODAD/91YN6bU0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ding Feng <dingf3ng@gmail.com>,
	Damien Le Moal <dlemoal@kernel.org>
Subject: [PATCH 6.12 463/555] zonefs: ignore RLIMIT_FSIZE above LLONG_MAX in zonefs_write_check_limits()
Date: Fri,  4 Dec 2026 19:08:26 +0900
Message-ID: <20261204100626.988632922@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ding Feng <dingf3ng@gmail.com>

commit fb5289b697c965581104bafdd875b969a1db3e79 upstream.

zonefs_write_check_limits() follows generic_write_check_limits() and
has the same problem: it stores rlimit(RLIMIT_FSIZE), an unsigned long,
in a loff_t, so a soft limit between 2^63 and RLIM_INFINITY is negative
and every write fails with -EFBIG and raises SIGXFSZ.

Keep the limit unsigned and apply it only when it is at most LLONG_MAX,
as the generic helper now does.

Fixes: ebfd68cd0c1e ("zonefs: Fix O_APPEND async write handling")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5 Frama-C
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/zonefs/file.c |    9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

--- a/fs/zonefs/file.c
+++ b/fs/zonefs/file.c
@@ -390,15 +390,16 @@ static loff_t zonefs_write_check_limits(
 {
 	struct inode *inode = file_inode(file);
 	struct zonefs_zone *z = zonefs_inode_zone(inode);
-	loff_t limit = rlimit(RLIMIT_FSIZE);
+	u64 limit = rlimit(RLIMIT_FSIZE);
 	loff_t max_size = z->z_capacity;
 
-	if (limit != RLIM_INFINITY) {
-		if (pos >= limit) {
+	/* No file position reaches a limit above LLONG_MAX. */
+	if (limit != RLIM_INFINITY && limit <= LLONG_MAX) {
+		if (pos >= (loff_t)limit) {
 			send_sig(SIGXFSZ, current, 0);
 			return -EFBIG;
 		}
-		count = min(count, limit - pos);
+		count = min(count, (loff_t)limit - pos);
 	}
 
 	if (!(file->f_flags & O_LARGEFILE))


