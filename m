Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796864182;
	b=iWjboouU1pzEEyj9Vv/qIPbUr70InzRBTEbab+hUKj1gfX6fThIbHAcQWXKOfmarc8BP
	 te5LoYSyxAGEgax8VTbuvLqpW+kgjEIh8w4afYiwjIpYs6mvfQcKgqspdGj2t1szIOZqX
	 klsJp/VURJsaZ7xFvaaXcsPlam8NqUJ23gw1AKBTkA9jToJeTmNtQNAR4UC30Q3wN8dgu
	 tBzjFY4VMxH2uPOC130KtbrHK4oiF7txOr9z7L+/woFr+4GkJAI43Vq0uvyk5gYXXoXru
	 Ri2FqiNio8U8U56Vejz6ubTi4lRW9KHxLgLHBsnEI0p3syu4aVSAlrT4BrQ7ZQdE5dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=lNDIguksq/D9rd9gbHEJ90ez2c+XTL4cK0C4cb94GQs=;
	b=kspDMjCc8WQ6kQuClbjO2KDRtu9xzgSvhyvfT762AKqAsGzqRdONtXQoC+smbcyYhw6a
	 qNhOa+y57YVBggRhLLUMyoxCQkSrXDyI92+22h9LQY0sIA6YBt7XjmHLMJirUD2DrkDF9
	 e2kyW7cvkqZJuggrFAyTS1s0O5VpW3cOprodpEepBwaS+idJspxB78ycmlqzn83p3VErt
	 4rE9o93lfPu0XOJA+2ClVeQwS4Iw9g8fXzJ9dITEyPDL2zRwo/yOghqUfCF8+uVaLmUFK
	 Ek31GI8S+hRoWYBDI1dLeajgVogBzwLqckH4+YNqzam1WEpVwXs2biy+mWwYKp5vB2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=3rNhWknh;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=PJrTMJg6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B300606A31A;
	Thu, 10 Dec 2026 00:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B300606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=3rNhWknh;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=PJrTMJg6
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ITdT42304347;
	Thu, 10 Dec 2026 00:55:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=lNDIguksq/D9rd9gbHEJ90ez2c+XTL4cK0C4cb94GQs=; b=
	3rNhWknhpoTW/gw16zry8ddw/sUC6Y5lfgTpSU+5eRnk4CE+p5l+lUzsITg74+UI
	6d65wBt2e1QO2Lsia3fXowN2QQI7XiMbTEStrx70J/Apjd8XTLPdIqp4zxmheRww
	kWgomiZR3f1Xphazr4pr8pM/6AQLUMSnWjZCZBDAl1AYFcyFm2Lq9cU0K6wG07Jx
	De4mHttSmORvEzESpJ0LCBAMQEAgw6NPWgVhVTtmcin+ZCN0RP4Cj+ggYJPrkp0W
	shdTTOP8SyPrcJ1n197ZsOyxVaCkYd6cUvDzsDSXkD+ABNSrFnUX0QvdDV4npRrR
	UK9UaJjM/uNoV+JYMOv3Sg==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcb5r7hyt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 00:55:38 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MaLg94085839;
	Thu, 10 Dec 2026 00:55:37 GMT
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013042.outbound.protection.outlook.com [40.93.196.42])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jffx338wb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 00:55:37 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QPAXFfZ10gX3F3oFLUFRfA48mQAGzyNDtxJAo7topzalqzNDPDBcWugHxRBgfgD1rtXFzzqOQcSw+5dfq1Mb6w1+bwWPlWRJYQE9jKiCKOiqsnf5d29N5VId9W3e+mhkWN3wlTAVqBH3Pmkf+ENtDfC7jxfSA95vcxUlW+viGctoBLIT7UblRBja5K3ktg4MYF5UowY4D9L84vdE+6NZxVtSnTgi3o1RYf9v7N8fr0lW+zJjKFy+vF7/pTye0kX8UJ63YfaEH4hsQl4VOmFAgEnbM6i6ot3qDBCRgLamdsWyE8lDIpsgH3J/j2hLVjprUksNsY+HpRdEMTHwnT7EDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lNDIguksq/D9rd9gbHEJ90ez2c+XTL4cK0C4cb94GQs=;
 b=wZRp/gBXWVUWG7fGN1lv9K3lU5AbsjmhfzcGszQdOSVlbzMya6XhNEAN3cxys85AEhWY5WA6ri9aEj16s3+8gskFdva1R/Ihwx080wPhcMYZZERwMMj8HkFv0WQGfJve/6I5owljUiMNM/ieWwxqP0+wp+JM641eGeAyWErSlg4BySbKRWZqJwZQwKCfo5gHcxmvqGbY+TjdPhpXouvSg7Ce9IcEa4m+jn/1D0Nbq+mhKBBYemfCHQYs9OZwKkwNFw6HSZhgaWHG4icKywyoLFUNh8ljeeuUt4uX+87vClCY68rX1/9CxmlitDit4Qz867ZTMf0zEr5Cn5tLvUTHZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lNDIguksq/D9rd9gbHEJ90ez2c+XTL4cK0C4cb94GQs=;
 b=PJrTMJg697pkmWnZe6+8paMx+DDgtwCfgP+sp/L57TIG/Hsqs41CscxJWEaBvL9j3iNNt9SSNXrxzfMigBDYEdd2tjydnv1Wt7EF/SfmJagHZQHIwfO7Ah6JcpN4EL4EZzuhEwOhgc+APQvbx0UStui9250H9JiT9x9s+WdhIM4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DS0PR10MB8080.namprd10.prod.outlook.com (2603:10b6:8:1f7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Thu, 10 Dec
 2026 00:55:32 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 00:55:32 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
        linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>,
        Andrew
 Morton <akpm@linux-foundation.org>,
        Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Daniel Gomez <da.gomez@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai
 <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Jonathan Corbet
 <corbet@lwn.net>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Luis
 Chamberlain <mcgrof@kernel.org>,
        Martin KaFai Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
        Petr Pavlu <petr.pavlu@suse.com>, Randy Dunlap <rdunlap@infradead.org>,
        Sami Tolvanen <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
        Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
In-Reply-To: <CAEf4BzbLi_0g=xPp9BkpzUkCxKiv4uFnz+T=YdV3K8R_v=ZQBQ@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
 <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <87jyli3tda.fsf@oracle.com>
 <CAEf4BzbLi_0g=xPp9BkpzUkCxKiv4uFnz+T=YdV3K8R_v=ZQBQ@mail.gmail.com>
Date: Wed, 09 Dec 2026 16:55:29 -0800
Message-ID: <87ecbq3qf2.fsf@oracle.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: PH8P221CA0005.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:2d8::10) To SN6PR10MB2557.namprd10.prod.outlook.com
 (2603:10b6:805:3f::22)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|DS0PR10MB8080:EE_
X-MS-Office365-Filtering-Correlation-Id: fbf18071-8837-4313-5a4d-08df56584ab2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|4143699003|5023799004|18002099003|261009223027099003|6133799003|22082099003|3023799007|10067099003|261102124527099003|261026121527099003|261021121427099003|56012099006|261022105027099003|261026140227099003|261022115727099003|261028144727099003|261102123227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	YgqjOdJg2co7Miv+7Mul/HyC8E8xppPsaGQ/ZbGIhex6DNbshRJPdNt8GR2dKTys/wPZzgYB4xAIJP//nZB8f5nWyfrsMcp7wN4yVrcoj+zpM8SEey39VQqCnN3M3Fnjmdwxv9kmbsA/VXYlEuoc52XaC5163Aoj/pVXLipYbjQ1KPX4cCSZTa3BVM9MPgZWw9oC9yK031IPvm8DzI8XmUsJIFokEsjZzlz+8qcXw7XkMbaesdwYm9CAThvWWoLK9yUa6mmTp/TXCob2T8DXppQG8DgVxOJO5dm30dbrAm1q3Y6HyIdVJtYg4/kcP8ErRpp94qEBLP0RZ9cgUL5297P4QaJr7X6fzXdlze78dkOenZI3IfVziFGcoGIZVOsM+Y/80E3DA/VQfvf+rXI6mFTqUIwipfr5eoCdKLLDIRdvntyLWxcK21Rb3yjcyhB/DAsF6QiFozsvHzRo9lUYEujG9gvifmlsfM4+iyHFi+54aAy+wJOMToxhN/8VlL0OYqw/4dP3ph6/CgEIi10Z1f7X5aLTCAuFv9EdJZ70/1EcGUbt5+mRMjtIawGRrGrJxdpIltxVBYGsqFdhdmqO1ALyEQ6ftmRM35WOovPy9ETbIvFcr1T+A1FIyQeDjEgt
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(4143699003)(5023799004)(18002099003)(261009223027099003)(6133799003)(22082099003)(3023799007)(10067099003)(261102124527099003)(261026121527099003)(261021121427099003)(56012099006)(261022105027099003)(261026140227099003)(261022115727099003)(261028144727099003)(261102123227099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eWJRaUg5eS9RYjFweXUwTFc0MExDcktERFArdGNtYnVvZmkyNW0xOExDMXBa?=
 =?utf-8?B?ZkEybU1WL0xLUElKVW0vQmpobS9Ebkl0WnBtbmk0YmhXSldEUEo0eW5ock80?=
 =?utf-8?B?Tk5zRkE0Zks5bkVzcWE1Vkc3SVU5QVZxUXV3dE5qc0Zvd2lvRHNXR3htTFhx?=
 =?utf-8?B?UWZ0OUJKaGY1aFY3NlVCb1ZlTkFRTTdVT2RJYTFYVU9iaTc1MlFwVzFCUzdr?=
 =?utf-8?B?WjlRR25YVm00TW94WVZvUmdia3pqWmcrbWloVkNGMlVzTVpMbFhJUTRBNlI4?=
 =?utf-8?B?YVVlY3FFN2x0dnFibDZ1RFp3Ujd0WXJTNlc0T2YzME1nVXhVWHVGTis3Skxz?=
 =?utf-8?B?RnU3NFQ1eEpTVWRvdlc0bnF5bjlCRjY2VU43QzFTSWk5dDJ3NStCTVY2RUp3?=
 =?utf-8?B?UW1lMDRUVjVmYnVDWUxaM0M0UFNpRGhtbEp2a1FVREdSMGVjZ1BiMGVyNjVV?=
 =?utf-8?B?aGUvMnRCcnZCT0dqMWtLRTlDRmlzSkMvelcxbURyajB1K2VodmFlUlBnMjla?=
 =?utf-8?B?Z3JQWDNzaVlqckkyUXZZK2pkM1BQeHljdjJmRHF6YTIxZTBmbEJhOHRuS0lI?=
 =?utf-8?B?Z3BiVlFVNnVYdmRnczU2cDB0aGx2NEVqd0V2U2lXOUhTZnc0VTExOWs4UUZJ?=
 =?utf-8?B?WW9WTGZWWjQ2aHU3LzlMZ3RWN0hFS1ZVNlNtRStYZi9KdUhhOE9qV2syZVQ3?=
 =?utf-8?B?ZmZqY0FEeHdYbnArM3BJekt2a3FWTElsZDJnUURSbFJLN0Yra1VkeXdFVEF5?=
 =?utf-8?B?cTc4OVBBT0JBU0pxS1Jkek5XbTZGUVFyVXJOWGVrVTEvemlsckRBQUE4V1pV?=
 =?utf-8?B?aTJ3dUpQdEFXUGhkK2d2Zmp4MzFxbEdVbG1VRng5aDRqOE95blJBOFA5Sm82?=
 =?utf-8?B?UkJLMFdsWkladjh5NTVtMlRTZzQyTU96UUVuLzlQS3hPeXVCSHRRMVAyaTl0?=
 =?utf-8?B?aFlnSDdyeEdVNXp3TFZZamNmTXc5NUh6eDdDUzlCU0dXTDhLc2xUQlFHcGlp?=
 =?utf-8?B?dmRmMm1DSXcyYW5SN2I5M3ZiUDdYK2NTMWdnaVlmSGNzZ3laRFVpcEQyMFY4?=
 =?utf-8?B?VWROaXV3dnVwVHpsb2VNZ3hiWVFFR2hlUllZZ3JGSDdMZlJXRWgzQWwzL252?=
 =?utf-8?B?dXRSRE0rMERkTVZpcG5kWVZ4M3Z2bThDMGt6Z3AxbWVTNnlEckE1V2JPd3pl?=
 =?utf-8?B?Q2g3N3hWUDMvVGJMS2tFdllYSHNJNkdEV0lsTVdhS3NIR2hIUmpTOUZOQmJX?=
 =?utf-8?B?aitOQnlHMXZ5bFVOUzlnUGxQU0tteWxmMUcrMHhFL2R5OElEeVBHR29KeFRz?=
 =?utf-8?B?b01BY1hhdEdNVzFvWTNROUxuSVlsQTYxdm1lL2J6ck5ybVptMnZpK0hTMjBv?=
 =?utf-8?B?eTJqQ0xTM1lReVBMRzdNYUxYK2RuVCsxdlNGVzVVNXk2dlM2S2VkSFRwdzJQ?=
 =?utf-8?B?TmxqQjNOWEs2R0N4cVZ0VDRnMFBlTkJOOE9tdWhRbFM2RGdjZFhNT0F0Z2FJ?=
 =?utf-8?B?NERCVDVzMW5CLzFFNUxtcWtLdk9HY1RPdkx1czVjcEltOW1ZUndxaERVNmMv?=
 =?utf-8?B?MG00VmRNa2laZVBJOEhPdS9OTWI5azAyZW40ODBXVDNhOTdxdDFEb0cwMHl5?=
 =?utf-8?B?U0dtZlNVQmFlSVlvY3NtSW8yOWJQTlRvOUN6WDJqaGhXa2syNkdPMEtMcDlC?=
 =?utf-8?B?VWxES2tkRS95Uk9Iak5Nd3BwUHMxUEdUNmVqZ2J5ZFZQVkhBV3JQWTU3WEhh?=
 =?utf-8?B?ZzhBOUxTZnd5dFVjM1oyYkJzSVM5OGZJVlYra0l4TWtIT0FTY0dCTW1wVStQ?=
 =?utf-8?B?SGQvUllwbHVjSTB3N2pLSjlhR3ZZUU5HZnAzeTRYZTNuV2svUDB6cFJGcFNk?=
 =?utf-8?B?NG1VdGdUN0tJOWI0aDI5SlptYzFXdi9yU2NoRmJMTXRud0prOHgxdjhwcEhz?=
 =?utf-8?B?b1YxOCtGdUIvYXNESTMyUDVFZjI5TzlBQUJ1Y0VDc2h0UUFaTDJOT2dsNC9S?=
 =?utf-8?B?K1d3UGF0c2ptaEFNSnM0VzBkQUxEU3ZkQU9PYzArWUJIaVNHWlpDZ1dHeVhL?=
 =?utf-8?B?QlMxdE1rTTlTUzhMVGhOc0ZGMHk0UTlMMmd0YmZpNHJaNjJKeEpCeG1hN3p5?=
 =?utf-8?B?amZnNDlKT2pEQ3ZVTDNlelhmckswUmJOZm42YnhkSEJ2S1VtL1RIVS9HSnAr?=
 =?utf-8?B?U0NiMHc2NTQ2L1BHaGhmZDdMRjV2VkcybEdxcjJhTEdzcTR2NWU0NlBHS2tB?=
 =?utf-8?B?cC92a0ZuN0JZbkk5TWZFNGNpWXdUNCs4UE5XaXFwZHg4VzdmblREQ1FyVk95?=
 =?utf-8?B?czc3UVY1OGlnSUwrUEcybHRBaUlrb0Exc2J5TzhjSFR5WFJ3YjlpRmlyNHF6?=
 =?utf-8?Q?wISsGZZbC+mYw+Bc=3D?=
X-Exchange-RoutingPolicyChecked:
	TgveQk7uR4wtzp70z56f/UDTII7jEUiwRI4Xx1atFYhFVbzO+YfeRdZxy1zeTpe5Kq1zYYE6D2Z3bzvZ1/EJ0r31s+K/qjV58iBVfsGKWsw1W86ogV1/EfDiG+5z9rmGoLGiy3YRFjbbGp75uuAimQ5tSlgc802kXrZdJ9XJuXDnP4nZjOHkdvnp7EJFipdCl0t0tOQU5wxmXojhQfuOpNkSSPyopl75wYNeZMUyZ5KDqqDIFS2H4GtBIo/9N5qyXfSzurFcTv5BjyUiqx7v16wMMX2V+jAQ8kq0/duequx7ZZk5ifSFlVSIgb8VFOM5R4+IHvt6kX/hjur4LcVFGw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	OFHKMgqn+RF1UAdpfCqgdhxdCMgVQiHMDjSOtLu/qjZIJ8C8l3zdNe+ZlVDYuoMG+SVW6wVXH19te2Gf7AvKUxlMXINAk++QJBnF79CMsH9QcIwHtBmmmQushCByp7ZxPg7/tP+KskRU2+9SzWPBAdwpqIZ/hQSpmhfOsocqETky//l8ZFDmXG46PBSNT2VAvNa9MuAcff6ssBXQXXhCQQhrM68CFXs3GKeEkWR44WwiAxzmkuIfFWM5SKJPgCSNC66lHKHn5xxio8H1JW+TKiMjqQIHPMYDFmnKUwf23ti19gkDIIiWuquO08l4yDZBlqQifc4mU0/RQvTeN5xY4vYz/J0dRqC43MCZFMjiintSxc+7CKNoL9Feigp+kHBv+tOZgfjwoJnefz1LFmx8gdaB7pLsYP27CrtXe2rTip4jZUMEVk2EYyB+yzrJ7DWtdEJ723vv4qOeq9zNo2paS5QUQ+CGL5HSHTMG/7SQqcmR7GIEA/vcu7abK+kvjLT+F1wusokuV+zEZlPE0jQMtEXyPdD7xZPWCnsIjhoEx4L5s4f7p8/K83onk58Dj9xdb3WBadqx9lm71q+VDx9GPwYIftDnCiuvkx4RMKnaSlk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fbf18071-8837-4313-5a4d-08df56584ab2
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 00:55:32.1703
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dI3t+VZdww/i6lQEWcRpPDwK8pyJU9P3n7bLtX9TkK0KvzdtkGc39nUf1/bnQhHhl3CHKgLQvoDQwvoawgEMuS7mjDNodSMj6tlxYzx6d28=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB8080
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 lowpriorityscore=0 suspectscore=0 mlxscore=0 malwarescore=0 mlxlogscore=999
 adultscore=0 spamscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612100003
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwMyBTYWx0ZWRfXwDuQuM+eL28h
 d89gWYJI1cwYDMF1ejgWh1KXUMbdKzmIFq+nWotKs9N8u7zV4gHH34blWRyU+BcZHDQW0mBG5I+
 arDPOA0pkdQhgqFEVtS7R5TgkArQzcoA+oU3xIX80ePc0y+Nbf7zWQb6nvO4crRdDrntNxYnAu+
 ylU8OgDhY2FeFyna6e5uB/bRJ75RTGipdgSFZMYQj7z8kttpWJYrsU5KdHEiYhe0hfQ+uR6ciUZ
 fslY4N1u5jrffL//A0agLy03JVy3SoIiS/qhhZ9MU7K9rJL4/icguad5TXOdtPZM4gFRelSz6BF
 CnoahExcf+mVWNA+F6aZ6meCwDYiheG0gHGkzJuDHcK/RHKcEikLtsA9GjDQaVrbB8tntz2+Gkh
 QZhnkCP1H8Bx+/gAVMP1XXhdr09bUv8qfNeLomwlXZVrPW2VIESMcfcbHyG/SXzZtKNSCE3jGU4
 MiDOjaYJSVcvIQZ/+ulJRGxaE4GMhVHDdi6fByV8=
X-Proofpoint-GUID: z0f_-ycCN21KQuTpUmQizD7G82PF5-jc
X-Authority-Analysis: v=2.4 cv=e4WT2qp/ c=1 sm=1 tr=0 ts=6b19f88a b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=7Gl3-_t3PgB9XO-mQDs3:22 a=UXIAUNObAAAA:8
 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8 a=1HsjBagaRrfHttboGUEA:9 a=QEXdDO2ut3YA:10
 a=a1s67YnXd6TbAZZNj1wK:22 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12100
X-Proofpoint-ORIG-GUID: z0f_-ycCN21KQuTpUmQizD7G82PF5-jc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwMyBTYWx0ZWRfX10r9tN96uhMx
 6GpyjdRaWiM6Ik3I1+1DxOqC0DwvrBrynXf4SmkcvckIsfNXK5mUpcdOa8w2PM3WHoGT/lKM3OB
 kvZ+sKZ2rc1+IUF8CcpAovRqSUz4JRmmB+co8DmKePdImxnq6NF5

Andrii Nakryiko <andrii.nakryiko@gmail.com> writes:
> On Wed, Dec 9, 2026 at 3:51=E2=80=AFPM Stephen Brennan
> <stephen.s.brennan@oracle.com> wrote:
>> Andrii Nakryiko <andrii.nakryiko@gmail.com> writes:
>> > On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
>> > <alexei.starovoitov@gmail.com> wrote:
>> >>
>> >> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@o=
racle.com> wrote:
>> >> > Since this extra BTF data is not expected to be frequently used, we=
 need
>> >> > a way to have it enabled without costing much system memory. We use=
 the
>> >> > same tristate approach as was introduced for BTF inline call site i=
nfo:
>> >> > a new "vmlinux.global" sysfs file is created. The data itself can b=
e
>> >> > built-in, or built as a module which is loaded on demand.
>> >>
>> >> Let's put the VARs into .BTF.inline instead.
>> >
>> > two different data sets for two different use cases, is it really a
>> > good idea to lump them together? I'm trying to understand what's the
>> > really disadvantage to separate vmlinux.global set of BTFs, and I
>> > don't see much. why not?
>>
>> I can't really speak to this. I'll let Alexei explain his reasoning.
>> I'm willing to go either way maintainers prefer. At this point I have
>> both approaches implemented and ready to share :)
>>
>> >> vmlinux.inline is loaded on demand already.
>> >> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
>> >> The kernel code doesn't change, and the next kind of debug info can g=
o
>> >> there too.
>> >>
>> >> Also drop DATASECs. kallsyms has the addresses.
>> >> Without the offsets there is nothing to dedup, nothing overlaps, and
>> >> kallsyms can stay where it is.
>> >>
>> >
>> > for static globals name is not unique, so having offset/address would
>> > allow to disambiguate them, no?
>>
>> Yes, though this isn't as helpful as you'd think. It does avoid type
>> mismatches. However, unless there is a way for a user to specify *which*
>> static global by that name they want, the user can't reliably look up
>> that variable anyway. Most of the time we lookup variables by name, not
>> memory address.
>
> user can at least enumerate all of them and have their type and
> address.

Internally yes, drgn would be aware of the multiple variables.
drgn doesn't have an API to expose this data (variable lookups can only
return one result), but it could be added.

> you can imagine situations where what you got is address and
> you'd like to figure out which global variable it overlaps with (if
> any).

Yes, this is the case for stuff like identify_address(), which looks up
a symbol by memory address in an attempt to describe what your input
address may be. That is with symbols, not variables ("Objects" in drgn's
terminology), but the idea is similar, and it is definitely useful.

https://drgn.readthedocs.io/en/latest/helpers.html#drgn.helpers.common.memo=
ry.identify_address

> also, why can't we encode CU path in DATASEC name or something along
> those lines? or, you can have decl_tag attached to each VAR with
> file:line info, or something.
>
> all this is super custom convention, which is why having it in
> separate vmlinux.globals would make it a bit more palatable, IMO

I definitely like the idea of encoding CU filename in a DECL_TAG, only
for VARs whose names are duplicated. I'd worry that including the info
for ALL variables may be too much bloat.

After all, this is runtime information that ideally provides the minimum
necessary to unambiguously interpret the kernel.

Anyway, I am interested in these extensions to BTF as well. But as I
said, Oracle CTF hasn't fully handled these cases either, and it works
quite well. Are you wanting to resolve the handling of duplicate
variables before merging this?

Thanks,
Stephen

>>
>> Drgn can disambiguate variables using the filename of the CU that
>> defines them[1]. This works for DWARF, but BTF doesn't have the
>> necessary info.  It would be interesting to add such information to the
>> BTF, if feasible. But I don't think it's necessary for this to be very
>> useful as-is. Oracle currently uses drgn with CTF, which doesn't have
>> the capability to disambiguate duplicate static globals either. It
>> hasn't posed a problem to us.
>>
>> [1]: https://drgn.readthedocs.io/en/latest/api_reference.html#drgn.Progr=
am.variable
>>
>> Thanks,
>> Stephen
>>
>> >> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
>> >> The name .inline doesn't fit then. It's new in 7.4, so it can still b=
e
>> >> renamed. The diff doesn't do that.
>> >>
>> >> It replaces the whole series:
>> >>
>> >
>> > [...]
