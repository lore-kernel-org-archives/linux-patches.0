Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913863;
	b=mDRgHOeFFGvyXLY21ofYXKk0k77pq3B6l0Lz8PpO/UTvbzGT3/BC+0s5NE99RhigMxju
	 7ZdMum/VJaZT5WQeJFZP2ob+8sleeL2PPprMQSCUvTs94w4n1UIPmamaOVxfCBUPspR0r
	 TNomFezWQvTelkswDp1Ys+TIK1tUeQey8JqgSKMm00lN6avqiSWqtoOPjft9BXwob46Pv
	 y0BErciPZ16ATKsDV8915qfLvT4QtOR08iIA7dvX6RYZvWcivr3OBl9N+LAlmd2yLhpyx
	 4KQbyBugp3d4MEb2dDpAOvTTWrdH5JiWUux1GePEjGCPiLTMcJKAQOk1FRQv1K6j/EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913863;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G6ZI5xVunrO4Qs6TcEwOMzrHhWlpfMFbjNkyzhWXRJU=;
	b=PYmWETyGzReypcKNUfnS2CHYN+qOZOvqx30ibu20nSbq8An/m5gSDa611pV82FWEhb8d
	 PMNBlgNPF7Y0CxIsO0F+60qE5mjrkjzkaPkAj9HdzmoQ6VZ7dHHc+9j4kud/XSXl9XBjn
	 a7DsDLxJDZHmCdcLxnu7dtoOxFmxD3vFYYAT4df1H+BktI2j/yhKggeTQAx6uhkLDBRRg
	 /6+IWOF11yrc104eq6Jde83FCh4I2bXgAbC4LyYAuDgijN7dxEWVlH1HUdhd7VFxXZDwM
	 ApOOgY0Owxyd1Kwbv7qC3to9ExpUwLAE5Iywy6Z7N4LtwLs8wW0obufLfxOjeker4Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="zIXO1h/z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2BB606A327;
	Thu, 10 Dec 2026 14:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zIXO1h/z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E9C51F0092B;
	Thu, 10 Dec 2026 14:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913863;
	bh=G6ZI5xVunrO4Qs6TcEwOMzrHhWlpfMFbjNkyzhWXRJU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zIXO1h/zfPk9wBd4950qAm5+Lgx0ku6oJZVGxxdxR8X9Ndi2lfQtPueJ7GXKpU7Ep
	 YCXbcZNPtgB56CGDX9S/xnK4FZebQgc22vRmNYUebPAt6jXwW9hhBdyN5OR+1LDfxP
	 lxUIqE2GrOgMJv5ffsUfFoyc1jcMdKqdnPb9FWVw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bernard Pidoux <bernard.f6bvp@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 056/592] rose: test the length before the next byte in the facility loops
Date: Thu, 10 Dec 2026 14:32:07 +0100
Message-ID: <20261210134033.779476273@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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



