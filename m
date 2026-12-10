Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911621;
	b=3pluWmgz0SSrDcN7VPJQmc/MsFgT1yAbloqWhjKLNR/+7uIWYvxe4hZa+oi26QrGhlK8
	 z41Fp8UJuf/Q9smlIypxFXcNx8Baual8FF9qtwv9veSiNoiSfkhYCI+u9x+4PL8ju3WCe
	 xFCjDl6zK9MiPTTvQxqTuVi2e+3Pw1bS30GlYXFoga80bZY1qlL1Sl2QHTNQi+3K2B3vn
	 k7FT7WliDxegz7/m5lsDc+UPVh/fIJnSgkk2IAVvFMoziPzroYvUwWoIMUMekhu/u2UBG
	 3uGJf70HPkmjPkGqe2f21NUvVbW1sgUG9x4gViEqgu5qR+wahC9QHiXkEiVQUvEeLKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GbKIY7gM8mGVkk2be4YVmbC8mRsmxQHXujXOHf54Jfg=;
	b=X+2q4l5X9jOlffVuIxUgeIW80JxevNSMMu4wV1rOHB9kzxbHM67C//V4kzs/HUswdUxN
	 MhhfuhSbke3lo9Kpq56FsmcAhrtZGI+4An5Qhotc4bHggnSymmlxsvhkWR1rGCPAW71D+
	 /Q4OFpx0UegQlQZ4Pp1bj4m9eIuGqHBV0rJ88iU3KeGqDV7cC42+eK29bqNNYMvms4lck
	 eVpZz3XJ+y7EnMPOivEBiuoeyNG0Aflm4zozKYFELgLAm7H9aZd5cb86e84r3uGXlB1W9
	 L2v2iw+JDxYtmNSSBKMgj2T9gLPD6irBeaEz6xHJp7BBke3RGWwZnlWuPj9JosRrH1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="dtvcl/Y3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7C6606A32F;
	Thu, 10 Dec 2026 14:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dtvcl/Y3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D1121F0092B;
	Thu, 10 Dec 2026 14:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911621;
	bh=GbKIY7gM8mGVkk2be4YVmbC8mRsmxQHXujXOHf54Jfg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dtvcl/Y36sW84cl9dHB+raj6ob8ScJ29safQddBXweaK2G/JLciBsNmBID51EYMaC
	 qb4xpEpq9wFMcoLTKFjasVUGJeFo5anCmQ/uJYsnnXKFWhPB+2pQrc7T5l7FebN/vS
	 /9S+4gfgoE+NSi4Ata3sgsE5Np72tO7MJw5mcJPk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bernard Pidoux <bernard.f6bvp@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 025/588] rose: test the length before the next byte in the facility loops
Date: Thu, 10 Dec 2026 14:31:37 +0100
Message-ID: <20261210134032.655215414@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Bernard Pidoux <bernard.f6bvp@gmail.com>

rose_parse_national() and rose_parse_ccitt() end their loop with

	} while (*p != 0x00 && len > 0);

so *p is read before len is tested. Once the last facility has been
taken, len is 0 and p points just past the facilities field: one more
byte is read. With nothing after the facilities, which is how a CALL
REQUEST usually ends, that byte is past the end of the skb data. The
loop still stops (len > 0 is false), so the byte only gets read.

Test len first.

Tested in user space with AddressSanitizer, by building
rose_parse_facilities(), rose_parse_national() and rose_parse_ccitt()
unchanged: a well-formed facilities field at the very end of the
buffer, 04 00 00 01 02, gives a one byte heap-buffer-overflow read in
rose_parse_national() before the change and nothing after it. The
result of the parse cannot change: the byte was only looked at when
len was 0 or less, and then the loop stopped anyway.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Bernard Pidoux <bernard.f6bvp@gmail.com>
Assisted-by: Claude:claude-opus-5-5
(cherry picked from commit 04f81e5c5bed9fc856d459cb6f0819ce219b911b)
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/rose/rose_subr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/rose/rose_subr.c b/net/rose/rose_subr.c
index 4dbc437a9e229..eee86b4fd15b1 100644
--- a/net/rose/rose_subr.c
+++ b/net/rose/rose_subr.c
@@ -325,7 +325,7 @@ static int rose_parse_national(unsigned char *p, struct rose_facilities_struct *
 			len -= l + 2;
 			break;
 		}
-	} while (*p != 0x00 && len > 0);
+	} while (len > 0 && *p != 0x00);
 
 	return n;
 }
@@ -387,7 +387,7 @@ static int rose_parse_ccitt(unsigned char *p, struct rose_facilities_struct *fac
 			len -= l + 2;
 			break;
 		}
-	} while (*p != 0x00 && len > 0);
+	} while (len > 0 && *p != 0x00);
 
 	return n;
 }
-- 
2.53.0



